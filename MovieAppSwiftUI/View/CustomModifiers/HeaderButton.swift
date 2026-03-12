//
//  HeaderButton.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI

struct HeaderButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .foregroundStyle(Color.white)
            .padding(Spacing.small)
            .background(Color.cardBackground)
            .clipShape(Circle())
    }
}

extension View {
    func headerButtonStyle() -> some View {
        self.modifier(HeaderButtonStyle())
    }
}


