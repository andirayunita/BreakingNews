//
//  MockAPIClient.swift
//  BreakingNewsTests
//
//  Created by Andira Yunita on 16/12/26.
//

import Foundation
@testable import BreakingNews

final class MockAPIClient: APIClientProtocol {
    var result: Result<Any, Error>?
    private(set) var requestedEndpoints: [NewsAPI] = []
    
    func request<T: Decodable>(_ endpoint: NewsAPI) async throws -> T {
        requestedEndpoints.append(endpoint)
        guard let result else {
            throw NetworkError.unknown("No mock result set")
        }
        switch result {
        case .success(let value):
            guard let typed = value as? T else {
                throw NetworkError.decodingFailed
            }
            return typed
        case .failure(let error):
            throw error
        }
    }
}
