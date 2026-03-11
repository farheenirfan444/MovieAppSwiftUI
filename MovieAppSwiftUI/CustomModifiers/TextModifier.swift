//
//  TextModifier.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import SwiftUI

struct TextStyle: ViewModifier {
    let fontSize: CGFloat
    func body(content: Content) -> some View {
        content
            .font(.system(size: fontSize))
            .foregroundStyle(Color.textColor)
        
    }
}

extension View {
    func textStyle(fontSize: CGFloat) -> some View {
        self.modifier(TextStyle(fontSize: fontSize))
    }
}
