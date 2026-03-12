//
//  MovieCellComponent.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI
import Kingfisher

struct MovieCard: View {
    let movie: MovieModel
    private var imageURL: URL? {
        guard let path = movie.poster_path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }
    
    var body: some View {
        VStack {
            KFImage(imageURL)
                .placeholder {
                    ProgressView()
                        .frame(width: 150, height: 180)
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(30)
                }
                .onFailure { error in
                    print("Job failed: \(error.localizedDescription)")
                }
                .fade(duration: 0.25)
                .movieCardImageStyle()
            
            Text(movie.title)
                .textStyle(fontSize: FontSize.title)
        }
    }
}
