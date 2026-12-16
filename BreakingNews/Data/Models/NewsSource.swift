//
//  NewsSource.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import Foundation

struct SourcesResponse: Codable {
    let sources: [NewsSource]?
    let status: String?
}

struct NewsSource: Codable {
    let category: String?
    let country: String?
    let description: String?
    let id: String?
    let language: String?
    let name: String?
    let url: String?
}
