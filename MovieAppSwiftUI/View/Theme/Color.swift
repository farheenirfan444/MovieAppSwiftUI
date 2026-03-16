//
//  Color.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 10/03/2026.
//

import Foundation
import SwiftUI

//MARK: Colors
extension Color {
    static let background = Color.black
    static let cardBackground = Color(red: 30/255, green: 30/255, blue: 30/255)
    static let accent = Color(red: 235/255, green: 47/255, blue: 61/255)
    static let gray = Color.gray.opacity(0.5)
    static let textColor = Color.white
    static let redGradient = Gradient(colors: [Color.accent])
    static let blackGradient = Gradient(colors: [Color.black, Color.gray])
}
