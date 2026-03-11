//
//  MovieCellComponent.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI

struct MovieCard: View {
    let movie: Movie
    
    var body: some View {
        VStack {
            Image(movie.imageName)
                .movieCardImageStyle()
            
            Text(movie.title)
                .textStyle(fontSize: FontSize.title)
        }
    }
}
