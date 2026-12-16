//
//  NewsAPI.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Foundation

enum NewsAPI {
    case articles(sourceId: String?, query: String?, page: Int, pageSize: Int)
    case sources(category: String)
    
    private var path: String {
        switch self {
        case .articles:
            return "/v2/everything"
        case .sources:
            return "/v2/top-headlines/sources"
        }
    }
    
    private var queryItems: [URLQueryItem] {
        switch self {
        case .articles(let sourceId, let query, let page, let pageSize):
            var items = [
                URLQueryItem(name: "sortBy", value: "publishedAt"),
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "pageSize", value: "\(pageSize)")
            ]
            if let sourceId = sourceId?.trimmingCharacters(in: .whitespacesAndNewlines), !sourceId.isEmpty {
                items.append(URLQueryItem(name: "sources", value: sourceId))
            }
            if let query = query?.trimmingCharacters(in: .whitespacesAndNewlines), !query.isEmpty {
                items.append(URLQueryItem(name: "q", value: query))
            }
            return items
            
        case .sources(let category):
            return [URLQueryItem(name: "category", value: category)]
        }
    }
    
    func makeURLRequest() throws -> URLRequest {
        guard let apiKey = Config.API.apiKey else {
            throw NetworkError.missingAPIKey
        }
        guard var components = URLComponents(url: Config.API.baseUrl, resolvingAgainstBaseURL: false) else {
            throw NetworkError.invalidURL
        }
        components.path = path
        components.queryItems = queryItems
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 30
        request.setValue(apiKey, forHTTPHeaderField: "X-Api-Key")
        return request
    }
}
