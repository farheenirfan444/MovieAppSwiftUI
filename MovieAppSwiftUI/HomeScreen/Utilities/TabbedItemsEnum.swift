//
//  TabbedItemsEnum.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 10/03/2026.
//

import Foundation

enum TabbedItems: Int, CaseIterable{
    case home = 0
    case trailer
    case book
    case more
    
    var title: String{
        switch self {
        case .home:
            return "Home"
        case .trailer:
            return "Trailer"
        case .book:
            return "Book"
        case .more:
            return "More"
        }
    }
    
    var iconName: String{
        switch self {
        case .home:
            return "movieclapper.fill"
        case .trailer:
            return "play"
        case .book:
            return "ticket"
        case .more:
            return "ellipsis.circle"
        }
    }
}
