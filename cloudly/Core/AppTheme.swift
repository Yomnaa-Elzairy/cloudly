//
//  AppTheme.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import SwiftUI

enum AppTheme {

    static var isMorning: Bool {

        let hour = Calendar.current.component(
            .hour,
            from: Date()
        )
        return hour >= 5 && hour < 18
    }

    static var textColor: Color {

        isMorning ? .black : .white
    }

    static var backgroundImage: String {

        isMorning ? "morning" : "evening"
    }
}
