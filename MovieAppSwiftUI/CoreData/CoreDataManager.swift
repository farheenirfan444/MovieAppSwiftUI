//
//  CoreDataManager.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import CoreData


protocol CoreDataProtocol {
    func saveMovies(movies: [MovieModel])
    func fetchMovies() -> [Movie]
}

class CoreDataManager : CoreDataProtocol {
    
    //MARK: Variables
    static let shared = CoreDataManager()
    let container : NSPersistentContainer
    
    
    //MARK: Initializer
    init(){
        container = NSPersistentContainer(name: "MovieAppSwiftUI")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("CoreData failed to load: \(error)")
            }
        }
    }
    
    //MARK: SaveMovie Function
    /// This function is reponsible for saving movies in core data
    /// - Parameter movies: An array of movies
    
    func saveMovies(movies: [MovieModel]) {
        let context = container.viewContext
        movies.forEach { item in
            let movie = Movie(context: context)
            movie.id = Int64(item.id)
            movie.title = item.title
            movie.poster = item.poster_path
        }
        try? context.save()
    }
    
    
    /// This function is responsible for fetching movies from Core data.
    /// - Returns: An array of stored movies from core data.
    //MARK: FetchMovie function.
    
    func fetchMovies() -> [Movie] {
        let request: NSFetchRequest<Movie> = Movie.fetchRequest()
        return (try? container.viewContext.fetch(request)) ?? []
    }
}
