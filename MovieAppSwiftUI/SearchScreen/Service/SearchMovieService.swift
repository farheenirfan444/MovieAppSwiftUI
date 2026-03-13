//
//  SearchMovieService.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 13/03/2026.
//

import Foundation

protocol SearchMovieServiceProtocol {
   func searchMovies(query: String, completion: @escaping (Result<[MovieModel], Error>) -> Void)
}

class SearchMovieService: SearchMovieServiceProtocol {
    
    private let network : NetworkManager
    private let apiKey = "9b171df651373fbef57d316b5b943cdf"
    
    init(network: NetworkManager = NetworkManager.shared) {
        self.network = network
    }
    
    func searchMovies(query: String, completion: @escaping (Result<[MovieModel], Error>) -> Void) {
        let modifiedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let searchMovieUrlString = "https://api.themoviedb.org/3/search/movie?api_key=\(apiKey)&query=\(modifiedQuery)"
        guard let url = URL(string: searchMovieUrlString) else { return }
        
        network.request(url: url){(result : Result<MovieResponse, Error>) in
            do {
                let response = try result.get()
                completion(.success(response.results))
            }
            catch let searchError {
                completion(.failure(searchError))
            }
        }
        
        
    }
}
