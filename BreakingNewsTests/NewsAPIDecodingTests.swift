//
//  NewsAPIDecodingTests.swift
//  BreakingNewsTests
//
//  Created by Andira Yunita on 16/12/26.
//

import XCTest
@testable import BreakingNews

@MainActor
final class NewsAPIDecodingTests: XCTestCase {
    private var decoder: JSONDecoder!
    
    override func setUp() {
        super.setUp()
        decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
    }
    
    // MARK: - Positive Tests -
    
    func test_decodeArticlesResponse_succeedsWithNullableFields() throws {
        let json = """
                {
                  "status": "ok",
                  "totalResults": 2,
                  "articles": [
                    {
                      "source": { "id": null, "name": "MacRumors" },
                      "author": null,
                      "title": "Sample Title",
                      "description": null,
                      "url": "https://www.macrumors.com/sample",
                      "urlToImage": null,
                      "publishedAt": "2026-12-04T15:09:24Z",
                      "content": null
                    }
                  ]
                }
                """.data(using: .utf8)!
        
        let response = try decoder.decode(ArticlesResponse.self, from: json)
        XCTAssertEqual(response.totalResults, 2)
        XCTAssertEqual(response.articles.count, 1)
        XCTAssertNil(response.articles.first?.source?.id)
        XCTAssertEqual(response.articles.first?.source?.name, "MacRumors")
    }
    
    // MARK: - Negative Tests -
    
    func test_decodeArticlesResponse_throwsOnMalformedJSON() {
        let badJSON = "{ invalid json }".data(using: .utf8)!
        XCTAssertThrowsError(try decoder.decode(ArticlesResponse.self, from: badJSON))
    }
    
    func test_networking_maps429RateLimitedError() async throws {
        let hasAPIKey = Config.API.apiKey != nil
        try XCTSkipIf(!hasAPIKey, "Skipped when placeholder API key is set")
        
        let errorJSON = """
                {
                  "status": "error",
                  "code": "rateLimited",
                  "message": "You have been rate limited."
                }
                """.data(using: .utf8)!
        
        let networking = makeMockNetworking(statusCode: 429, data: errorJSON, error: nil)
        
        do {
            let _: ArticlesResponse = try await
            networking.request(.articles(sourceId: "the-verge", query: nil, page: 1, pageSize: 20))
            XCTFail("Expected NetworkError.rateLimited")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .rateLimited(message: "You have been rate limited."))
        }
    }
    
    func test_networking_mapsOfflineError() async throws {
        let hasAPIKey = Config.API.apiKey != nil
        try XCTSkipIf(!hasAPIKey, "Skipped when placeholder API key is set")
        
        let networking = makeMockNetworking(statusCode: 200, data: nil, error: URLError(.notConnectedToInternet))
        
        do {
            let _: SourcesResponse = try await
            networking.request(.sources(category: "technology"))
            XCTFail("Expected NetworkError.noInternet")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .noInternet)
        }
    }
}
    
// MARK: - Helper -

private func makeMockNetworking(statusCode: Int, data: Data?, error: Error?) -> Networking {
    MockURLProtocol.handler = { request in
        if let error { throw error }
        let response = HTTPURLResponse(
            url: request.url!,
            statusCode: statusCode,
            httpVersion: nil,
            headerFields: nil
        )!
        return (response, data ?? Data())
    }
    let config = URLSessionConfiguration.ephemeral
    config.protocolClasses = [MockURLProtocol.self]
    return Networking(session: URLSession(configuration: config))
}

private final class MockURLProtocol: URLProtocol {
    static var handler: ((URLRequest) throws -> (HTTPURLResponse, Data))?
    
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request }
    
    override func startLoading() {
        guard let handler = Self.handler else { return }
        do {
            let (response, data) = try handler(request)
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy:
                    .notAllowed)
            client?.urlProtocol(self, didLoad: data)
            client?.urlProtocolDidFinishLoading(self)
        } catch {
            client?.urlProtocol(self, didFailWithError: error)
        }
    }
    
    override func stopLoading() {}
}
