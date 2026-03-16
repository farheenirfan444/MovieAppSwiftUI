//
//  DividerModifier.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 12/03/2026.
//

import Foundation
import SwiftUI

struct DividerStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(height: 1)
            .overlay(Color.white)
            .padding(.vertical, 4)
           
        
    }
}

extension View {
    func dividerStyle() -> some View {
        self.modifier(DividerStyle())
    }
}
