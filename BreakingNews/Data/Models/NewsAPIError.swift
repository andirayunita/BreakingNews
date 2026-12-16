//
//  NewsAPIError.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Foundation

struct NewsAPIErrorResponse: Codable {
    let code: String?
    let message: String?
    let status: String?
}
