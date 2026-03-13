//
//  HeaderButton.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI

struct HeaderButtonStyle: ViewModifier {
    let padding: CGFloat
    func body(content: Content) -> some View {
        content
            .foregroundStyle(Color.white)
            .padding(padding)
            .background(Color.cardBackground)
            .clipShape(Circle())
    }
}

extension View {
    func headerButtonStyle(padding: CGFloat) -> some View {
        self.modifier(HeaderButtonStyle(padding: padding))
    }
}


