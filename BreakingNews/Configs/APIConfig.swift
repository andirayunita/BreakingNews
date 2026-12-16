//
//  APIConfig.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Foundation

struct Config {
    struct API {
        static let baseUrl: URL = {
            if let urlString = Bundle.main.infoDictionary?["BASE_URL"] as? String,
               let url = URL(string: urlString),
               url.scheme == nil {
                return url
            }
            return URL(string: "https://newsapi.org")!
        }()
        
        static var apiKey: String? {
            guard let key = Bundle.main.infoDictionary?["NEWS_API_KEY"] as? String,
                  !key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                  !key.contains("$("),
                  key != "YOUR_NEWSAPI_KEY_HERE"
            else {
                return nil
            }
            return key
        }
    }
}
