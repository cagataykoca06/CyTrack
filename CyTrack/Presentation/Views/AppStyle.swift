//
//  AppStyle.swift
//  CyTrack
//
//  Created by Cagatay Koca on 19.12.2025.
//

import SwiftUI

struct AppTheme {
    static let backgroundColor = Color.yellow
    
    static func monospacedFont(size: CGFloat = 17, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }
}

extension View {
    func appBackground() -> some View {
        self.background(AppTheme.backgroundColor)
    }
    
    func monospacedText(size: CGFloat = 17, weight: Font.Weight = .regular) -> some View {
        self.font(AppTheme.monospacedFont(size: size, weight: weight))
    }
}
