//
//  NewsCategory.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import UIKit

enum NewsCategory: String, CaseIterable {
    case business
    case entertainment
    case general
    case health
    case science
    case sports
    case technology
    
    var title: String {
        rawValue.capitalized
    }
    
    var systemImageName: String {
        switch self {
        case .business: return "briefcase.fill"
        case .entertainment: return "film.fill"
        case .general: return "newspaper.fill"
        case .health: return "heart.fill"
        case .science: return "atom"
        case .sports: return "sportscourt.fill"
        case .technology: return "cpu.fill"
        }
    }
    
    var accentColor: UIColor {
        switch self {
        case .business: return .systemBlue
        case .entertainment: return .systemPurple
        case .general: return .systemGray
        case .health: return .systemRed
        case .science: return .systemTeal
        case .sports: return .systemOrange
        case .technology: return .systemIndigo
        }
    }
}
