//
//  NetworkError.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Foundation

enum NewsAPIErrorCode: String, Equatable {
    case apiKeyDisabled
    case apiKeyExhausted
    case apiKeyInvalid
    case apiKeyMissing
    case parameterInvalid
    case parametersMissing
    case rateLimited
    case sourcesTooMany
    case sourceDoesNotExist
    case unexpectedError
    case maximumResultsReached
}

enum NetworkError: LocalizedError, Equatable {
    case badRequest(code: NewsAPIErrorCode?, message: String) // 400
    case decodingFailed
    case invalidURL
    case missingAPIKey
    case noInternet
    case rateLimited(message: String) // 429
    case serverError(statusCode: Int, message: String) // 500+
    case timeout
    case unauthorized(code: NewsAPIErrorCode?, message: String) // 401
    case unknown(String)
    
    var errorDescription: String? {
        switch self {
        case .badRequest(_, let message):
            return message
        case .decodingFailed:
            return "Failed to parse server response."
        case .invalidURL:
            return "Invalid request URL."
        case .missingAPIKey:
            return "NewsAPI key is missing. Please set NEWS_API_KEY in Secrets.xcconfig."
        case .noInternet:
            return "No internet connection. Please check your network and try again."
        case .rateLimited:
            return "Too many requests. Please wait a moment and try again."
        case .serverError:
            return "Something went wrong on the server. Please try again shortly."
        case .timeout:
            return "The request timed out. Please try again."
        case .unauthorized(let code, let message):
            switch code {
            case .apiKeyDisabled:
                return "Your API key has been disabled."
            case .apiKeyExhausted:
                return "Your API key has no more requests available."
            case .apiKeyInvalid:
                return "Your API key is invalid. Please double-check Secrets.xcconfig."
            case .apiKeyMissing:
                return "API key is missing from the request."
            default:
                return message
            }
        case .unknown(let message):
            return message
        }
    }
    
    var isMaximumResultsReached: Bool {
        if case .badRequest(let code, _) = self, code == .maximumResultsReached {
            return true
        }
        return false
    }
}
