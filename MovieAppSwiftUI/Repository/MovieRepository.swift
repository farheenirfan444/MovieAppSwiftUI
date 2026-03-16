//
//  MovieRepository.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//


import Foundation

protocol MovieRepositoryProtocol {
    func getMovies(completion: @escaping (Result<[MovieModel],Error>) -> Void)
    func getMoviesFromCoreData(completion: @escaping (Result<[MovieModel], Error>) -> Void)
}

class MovieRepository : MovieRepositoryProtocol {
    
    //MARK: Variables
    private let homeService : HomeServiceProtocol
    private let coreDataManager : CoreDataProtocol
    
    //MARK: Initializers
    init(service: HomeServiceProtocol = HomeService(), coreData : CoreDataManager = CoreDataManager()) {
        self.homeService = service
        self.coreDataManager = coreData
    }
    
    //MARK: Function to get movies.
    
    /// This function is getting movies from home service.
    /// - Parameter completion: This handler will run after getting response from home service class.
    func getMovies(completion: @escaping (Result<[MovieModel], Error>) -> Void) {

        homeService.fetchMovies { result in
            do {
                let movies = try result.get()
                completion(.success(movies))
            }
            catch let movieError {
                completion(.failure(movieError))
            }
        }
    }
    
    ///This function is getting movie data from core data.
    /// - Parameter completion: This completion handler will run after getting data.

    func getMoviesFromCoreData(completion: @escaping (Result<[MovieModel], Error>) -> Void) {
            let savedMovies = self.coreDataManager.fetchMovies()
            let movies = self.convertToMovieModel(movies: savedMovies)
            completion(.success(movies))
    }
    
    /// This function is converting the type Movie to MovieModel.
    /// - Parameter movies: An array containing movies of data type Movie
    /// - Returns: It returns the array of movie of data type MovieModel

    private func convertToMovieModel(movies: [Movie]) -> [MovieModel]{
        var movieModels = [MovieModel]()

        for movie in movies {
            let item = MovieModel(id: Int(movie.id) , title: movie.title ?? "", poster_path: movie.poster)
            movieModels.append(item)
        }
        return movieModels
    }
}

