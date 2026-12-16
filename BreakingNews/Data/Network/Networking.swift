//
//  Networking.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Foundation

protocol APIClientProtocol: Sendable {
    func request<T: Decodable>(_ endpoint: NewsAPI) async throws -> T
}

final class Networking: APIClientProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(session: URLSession = .shared) {
        self.session = session
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        self.decoder = decoder
    }
    
    func request<T: Decodable>(_ endpoint: NewsAPI) async throws -> T {
        let urlRequest = try endpoint.makeURLRequest()
        
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await session.data(for: urlRequest)
        } catch let urlError as URLError {
            switch urlError.code {
            case .notConnectedToInternet, .networkConnectionLost, .dataNotAllowed:
                throw NetworkError.noInternet
            case .timedOut:
                throw NetworkError.timeout
            default:
                throw NetworkError.unknown(urlError.localizedDescription)
            }
        } catch {
            throw NetworkError.unknown(error.localizedDescription)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.unknown("Invalid server response.")
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw mapHTTPError(statusCode: httpResponse.statusCode, data: data)
        }
        
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}

private extension Networking {
    func mapHTTPError(statusCode: Int, data: Data) -> NetworkError {
        let apiError = try? decoder.decode(NewsAPIErrorResponse.self, from: data)
        let code = apiError?.code.flatMap { NewsAPIErrorCode(rawValue: $0) }
        let message = apiError?.message ?? "Server error (\(statusCode))."
        
        switch statusCode {
        case 400:
            return .badRequest(code: code, message: message)
        case 401:
            return .unauthorized(code: code, message: message)
        case 429:
            return .rateLimited(message: message)
        case 500...599:
            return .serverError(statusCode: statusCode, message: message)
        default:
            return .unknown(message)
        }
    }
}
