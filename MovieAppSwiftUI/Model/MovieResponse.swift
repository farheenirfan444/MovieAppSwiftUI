//
//  MovieResponse.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation

/// This is the type for storing the result from API
struct MovieResponse: Decodable {
    let results: [MovieModel]
}

/// This is the type for movie data coming from API
struct MovieModel: Decodable {
    let id: Int
    let title: String
    let poster_path: String?
}


