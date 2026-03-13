//
//  ViewModel.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 13/03/2026.
//

import Foundation
import SwiftUI

import Foundation
import SwiftUI
import Combine

class MovieDetailViewModel: ObservableObject {
    
    //MARK: Variables
    @Published var movieDetail : MovieDetail?
    @Published var castList = [Cast]()
    @Published var errorMessage: String?
    
    private let repository : MovieDetailRepositoryProtocol
    private let movieId: Int
    
    
    //MARK: Initializer
    init(movieId : Int, repository: MovieDetailRepositoryProtocol = MovieDetailRepository()) {
        self.repository = repository
        self.movieId = movieId
    }
    
    //MARK: Functions to loadMoviesDetail
    
    /// This function is getting moviesdetail from repository

    func loadMovieDetail() {
        repository.getMovieDetail(movieId: movieId) { [weak self] movieDetail in
            guard let self = self else { return }
            DispatchQueue.main.async {
                do {
                    self.movieDetail = try movieDetail.get()
                }
                catch let movieError {
                    self.errorMessage = movieError.localizedDescription
                    print(movieError)
                }
            }
        }
    }
    func loadCast() {
        repository.getCast(movieId: movieId) { [weak self] cast in
            guard let self = self else { return }
            DispatchQueue.main.async {
                do {
                    self.castList = try cast.get()
                }
                catch let movieError {
                    self.errorMessage = movieError.localizedDescription
                    print(movieError)
                }
            }
        }
    }
}

