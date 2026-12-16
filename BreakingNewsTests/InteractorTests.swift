//
//  InteractorTests.swift
//  BreakingNewsTests
//
//  Created by Andira Yunita on 16/12/26.
//

import XCTest
@testable import BreakingNews

@MainActor
final class InteractorTests: XCTestCase {
    func test_getSources_returnsSourcesFromAPIClient() async throws {
        let mockClient = MockAPIClient()
        let fakeSource = NewsSource(
            category: "technology",
            country: "us",
            description: "Tech news",
            id: "the-verge",
            language: "en",
            name: "The Verge",
            url: "https://www.theverge.com"
        )
        mockClient.result = .success(SourcesResponse(sources: [fakeSource], status: "ok"))
        
        let interactor = SourceListSceneInteractor(apiClient: mockClient)
        let response = try await interactor.getSources(category: "technology")
        
        XCTAssertEqual(response.sources?.count, 1)
        XCTAssertEqual(response.sources?.first?.id, "the-verge")
        
        if case .sources(let category) = mockClient.requestedEndpoints.first {
            XCTAssertEqual(category, "technology")
        } else {
            XCTFail("Expected .sources endpoint")
        }
    }
    
    func test_getSources_throwsErrorWhenAPIFails() async {
        let mockClient = MockAPIClient()
        mockClient.result = .failure(NetworkError.noInternet)
        
        let interactor = SourceListSceneInteractor(apiClient: mockClient)
        
        do {
            _ = try await interactor.getSources(category: "technology")
            XCTFail("Expected noInternet error")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .noInternet)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    func test_getArticles_returnsArticlesFromAPIClient() async throws {
        let mockClient = MockAPIClient()
        let fakeArticle = NewsArticle(
            author: "A Y",
            content: nil,
            description: "Short summary",
            publishedAt: nil,
            source: ArticleSource(id: "bbc-news", name: "BBC News"),
            title: "Sample News",
            url: "https://example.com",
            urlToImage: nil
        )
        mockClient.result = .success(ArticlesResponse(articles: [fakeArticle], status: "ok", totalResults: 1))
        
        let interactor = ArticleListSceneInteractor(apiClient: mockClient)
        let response = try await interactor.getArticles(sourceId: "bbc-news", query: "apple", page: 1, pageSize: 20)
        
        XCTAssertEqual(response.articles.count, 1)
        XCTAssertEqual(response.articles.first?.title, "Sample News")
        
        if case .articles(let sourceId, let query, let page, let pageSize) = mockClient.requestedEndpoints.first {
            XCTAssertEqual(sourceId, "bbc-news")
            XCTAssertEqual(query, "apple")
            XCTAssertEqual(page, 1)
            XCTAssertEqual(pageSize, 20)
        } else {
            XCTFail("Expected .articles endpoint")
        }
    }
}
