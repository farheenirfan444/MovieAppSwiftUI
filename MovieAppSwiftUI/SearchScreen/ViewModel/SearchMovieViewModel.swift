//
//  SearchMovieViewModel.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 13/03/2026.
//

import Foundation
import Combine

class SearchMovieViewModel: ObservableObject {
    
    @Published var movies = [MovieModel]()
    @Published var errorMessage: String?
    
    private let repository : SearchMovieRepositoryProtocol
    
    init(repository: SearchMovieRepositoryProtocol = SearchMovieRepository()){
        self.repository = repository
    }
    
    func loadSearchResults(for query: String) {
        repository.getSearchMovie(searchQuery: query){ [weak self] searchResult in
            guard let self = self else { return }
            DispatchQueue.main.async {
                do {
                    self.movies = try searchResult.get()
                    print("I am search movie")
                    print(self.movies)
                }
                catch let searchError {
                    self.errorMessage = searchError.localizedDescription
                }
            }
        }
    }
}
