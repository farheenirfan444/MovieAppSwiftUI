//
//  MovieRepository.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 13/03/2026.
//

import Foundation

protocol SearchMovieRepositoryProtocol {
    func getSearchMovie(searchQuery: String , completion: @escaping (Result<[MovieModel], Error>) -> Void)
}

class SearchMovieRepository: SearchMovieRepositoryProtocol {
    
    let searchMovieService : SearchMovieServiceProtocol
    
    init(searchMovieService: SearchMovieServiceProtocol = SearchMovieService()){
        self.searchMovieService = searchMovieService
    }
    
    func getSearchMovie(searchQuery: String, completion: @escaping (Result<[MovieModel], Error>) -> Void) {
        searchMovieService.searchMovies(query: searchQuery){ result in
            do {
                let movies = try result.get()
                completion(.success(movies))
            } catch {
                completion(.failure(error))
            }
        }
    }
}
