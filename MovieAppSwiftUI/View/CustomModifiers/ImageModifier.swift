//
//  ImageModifier.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 12/03/2026.
//

import Foundation
import SwiftUI

extension Image {
    func moviePosterImageStyle(width: CGFloat, height: CGFloat) -> some View {
        self
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: width, height: height)
            .cornerRadius(10)
            .clipped()
    }
}
