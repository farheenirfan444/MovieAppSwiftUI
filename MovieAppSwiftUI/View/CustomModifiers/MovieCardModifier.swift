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
    func movieCardImageStyle() -> some View {
        self
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: 150, height: 180)
            .cornerRadius(30)
            .clipped()
    }
}
