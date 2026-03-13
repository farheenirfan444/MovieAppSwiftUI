//
//  HomeService.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
protocol HomeServiceProtocol{
    func fetchMovies(completion: @escaping (Result<[MovieModel], Error>) -> Void)
}

class HomeService: HomeServiceProtocol {
    
    //MARK: Variables
    private let network: NetworkProtocol
    
    //MARK: Initializer
    init(network: NetworkProtocol = NetworkManager.shared) {
        self.network = network
    }
    
    //MARK: Function to FetchMovie
    
    /// This function is fetching movies from API.
    /// - Parameter completion: The completion handler will run after fetching movies.
    
    func fetchMovies(completion: @escaping (Result<[MovieModel], Error>) -> Void) {
        
        let apiKey = "9b171df651373fbef57d316b5b943cdf"
        let urlString = "https://api.themoviedb.org/3/movie/popular?api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else { return }
        
        network.request(url: url)
        {(result: Result<MovieResponse, Error>) in
            do {
                let response = try result.get()
                completion(.success(response.results))
            }
            catch let movieError {
                completion(.failure(movieError))
            }
        }
    }
}
