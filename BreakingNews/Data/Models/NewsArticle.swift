//
//  NewsArticle.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Foundation

struct ArticlesResponse: Codable {
    let articles: [NewsArticle]
    let status: String?
    let totalResults: Int?
}

struct ArticleSource: Codable {
    let id: String?
    let name: String?
}

struct NewsArticle: Codable {
    let author: String?
    let content: String?
    let description: String?
    let publishedAt: Date?
    let source: ArticleSource?
    let title: String?
    let url: String?
    let urlToImage: String?
}
