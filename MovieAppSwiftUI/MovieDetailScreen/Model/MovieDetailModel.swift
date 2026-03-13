//
//  MovieDetailModel.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 12/03/2026.
//

import Foundation

    public struct MovieDetail: Decodable {
        public let title: String
        public let overview: String
        public let runtime: Int?
        public let releaseDate: String
        public let genres: [Genre]
        public let posterPath: String?
        
        public enum CodingKeys: String, CodingKey {
            case title,
                 overview,
                 runtime,
                 releaseDate = "release_date",
                 genres,
                 posterPath = "poster_path"
        }
    }

    public struct Genre : Decodable {
        public let id: Int
        public let name: String
    }

    public struct Cast: Decodable {
        
        public let id: Int
        public let profilePath : String?
        
        enum CodingKeys: String, CodingKey {
            case profilePath = "profile_path",
                 id
            
        }
    }

    public struct CastResponse : Decodable {
        public let cast: [Cast]
    }

    public struct MovieDetailResponse: Decodable {
        public let results: MovieDetail
    }
