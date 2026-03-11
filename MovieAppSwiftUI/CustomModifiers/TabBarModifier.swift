//
//  TabBarModifier.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI

struct TabBarStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(width: 330, height: 80)
            .background(Color.cardBackground)
            .cornerRadius(35)
            .padding(.horizontal, 26)
            .padding(.bottom, 10)
    }
}

extension View {
    func tabBarStyle() -> some View {
        self.modifier(TabBarStyle())
    }
}
