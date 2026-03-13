//
//  MovieDetailService.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 12/03/2026.
//

import Foundation

protocol MovieDetailServiceProtocol {
    func fetchMovieDetails(movieId : Int, completion: @escaping (Result<MovieDetail, Error>) -> Void)
    func fetchCast(movieId: Int, completion: @escaping (Result<[Cast] , Error>) -> Void)
}

final class MovieDetailService: MovieDetailServiceProtocol {
    
    
    let apiKey = "9b171df651373fbef57d316b5b943cdf"

    private let network : NetworkProtocol
    
    init(network: NetworkProtocol = NetworkManager.shared) {
        self.network = network
    }
    
    func fetchMovieDetails(movieId : Int, completion: @escaping (Result<MovieDetail, any Error>) -> Void) {
        let movieDetailUrlString = "https://api.themoviedb.org/3/movie/\(movieId)?api_key=\(apiKey)"
        
        
        guard let url = URL(string: movieDetailUrlString) else { return }
        
        network.request(url: url)
        {(result : Result<MovieDetail, Error>) in
            do {
                let reponse = try result.get()
                completion(.success(reponse))
            }
            catch let movieDetailError {
                completion(.failure(movieDetailError))
            }
        }
    }
    
    func fetchCast(movieId: Int, completion: @escaping (Result<[Cast] , Error>) -> Void) {
        
        let creditsUrlString = "https://api.themoviedb.org/3/movie/\(movieId)/credits?api_key=\(apiKey)"
        
        guard let url = URL(string: creditsUrlString) else { return }
        
        network.request(url: url)
        {(result : Result<CastResponse , Error>) in
            do {
                let response = try result.get()
                completion(.success(response.cast))
            }
            catch {
                completion(.failure(error))
            }
        }
    }
}
