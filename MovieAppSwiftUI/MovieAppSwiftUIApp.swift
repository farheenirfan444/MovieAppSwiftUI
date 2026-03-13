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
        return HomeViewModel()
    }()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                HomeScreen(viewModel: viewModel)
               }
        }
    }
}
