//
//  ThemeManager.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 29.09.2025.
//

import SwiftUI
import UIKit

struct Theme {
    var accent: Color = .green
    var text: Color = .white
    var icon: Color = .white
    var backgroundGradient: [Color] = [
        Color.green.opacity(0.3),
        Color.green.opacity(0.5),
        Color.green.opacity(0.7)
    ]
}

enum ThemeManager {
    static func theme(user: User?) -> Theme {
        guard let user = user else {
            return Theme()
        }
        
        let gender = user.gender.lowercased()

        if gender == "female" {
            return Theme(
                accent: .pink,
                text: .black,
                icon: .gray,
                backgroundGradient: [
                    Color(red: 1.0, green: 0.85, blue: 0.95),
                    Color(red: 0.96, green: 0.70, blue: 0.90),
                    Color(red: 0.85, green: 0.60, blue: 0.85)
                ]
            )
        } else if gender == "male" {
            return Theme(
                accent: .indigo,
                text: .white,
                icon: .orange,
                backgroundGradient: [
                    Color(red: 0.60, green: 0.70, blue: 0.95),
                    Color(red: 0.45, green: 0.55, blue: 0.85),
                    Color(red: 0.35, green: 0.40, blue: 0.70)
                ]
            )
        } else {
            return Theme()
        }
    }
}
