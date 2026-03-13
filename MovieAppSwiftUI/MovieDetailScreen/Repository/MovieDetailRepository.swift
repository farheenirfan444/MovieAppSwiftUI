//
//  MovieDetailRepository.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 13/03/2026.
//

import Foundation

protocol MovieDetailRepositoryProtocol {
    func getMovieDetail(movieId: Int, completion: @escaping (Result<MovieDetail, Error>) -> Void)
    func getCast(movieId: Int, completion: @escaping (Result<[Cast], Error>) -> Void)
}

final class MovieDetailRepository : MovieDetailRepositoryProtocol {
    
    private let movieDetailService : MovieDetailServiceProtocol
    
    init(movieDetailService: MovieDetailServiceProtocol = MovieDetailService()) {
        self.movieDetailService = movieDetailService
    }
    
    func getMovieDetail(movieId: Int, completion: @escaping (Result<MovieDetail, Error>) -> Void) {
        movieDetailService.fetchMovieDetails(movieId: movieId){ result in
            do {
                let movieDetails = try result.get()
                completion(.success(movieDetails))
            }
            catch let movieDetailError {
                completion(.failure(movieDetailError))
            }
        }
    }
    
    func getCast(movieId: Int, completion: @escaping (Result<[Cast], Error>) -> Void) {
        
        movieDetailService.fetchCast(movieId: movieId){ result in
            do {
                let movieCast = try result.get()
                completion(.success(movieCast))
            }
            catch let movieDetailError {
                completion(.failure(movieDetailError))
            }
        }
    }
    
    
}
