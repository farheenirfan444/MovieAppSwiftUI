//
//  HomeViewModel.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI
import Combine

class HomeViewModel: ObservableObject {
    
    //MARK: Variables
    @Published var movies = [MovieModel]()
    @Published var errorMessage: String?
    
    private let repository : MovieRepositoryProtocol
    
    
    //MARK: Initializer
    init(repository: MovieRepositoryProtocol = MovieRepository()) {
        self.repository = repository
    }
    
    //MARK: Functions to loadMovies
    
    /// This function is getting movies from repository

    func loadMovies() {
        repository.getMovies { [weak self] movies in
            guard let self = self else { return }
            DispatchQueue.main.async {
                do {
                    self.movies = try movies.get()
                }
                catch let movieError {
                    self.errorMessage = movieError.localizedDescription
                    print(movieError)
                }
            }
        }
    }
    
    /// This function is fetching data from Core data through repository.
    
    func loadMoviesFromCoreData() {
        repository.getMoviesFromCoreData { [weak self] movies in
            guard let self = self else { return }
            do {
                DispatchQueue.main.async {
                    self.movies = try! movies.get()
                }
            }
        }
    }
    
}

