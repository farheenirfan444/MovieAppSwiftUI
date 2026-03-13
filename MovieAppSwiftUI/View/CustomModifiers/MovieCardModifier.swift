//
//  MovieCardModifier.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI
import Kingfisher

extension KFImage {
    func movieCardImageStyle(width: CGFloat = 150, height: CGFloat = 180) -> some View {
        self
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: width, height: height)
            .cornerRadius(30)
            .clipped()
    }
}
