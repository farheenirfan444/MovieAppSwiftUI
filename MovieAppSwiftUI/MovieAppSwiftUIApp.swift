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
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
