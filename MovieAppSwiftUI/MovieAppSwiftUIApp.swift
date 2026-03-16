//
//  MovieAppSwiftUIApp.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 10/03/2026.
//

import SwiftUI
import CoreData

@main
struct MovieAppSwiftUIApp: App {
    
    let viewModel: HomeViewModel = {
        let repository = MovieRepository()
        return HomeViewModel(repository: repository)
    }()
    
    var body: some Scene {
        WindowGroup {
            HomeScreen(viewModel: viewModel)
        }
    }
}
