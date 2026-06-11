//
//  WeatherBackGroundView.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import SwiftUI

import SwiftUI

struct WeatherBackgroundView: View {

    var body: some View {

        Image(AppTheme.backgroundImage)
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
            .overlay(
                AppTheme.isMorning ? Color.white.opacity(0.15):
                Color.black.opacity(
              0.25
                )
            )    }
}

#Preview {
    WeatherBackgroundView()
}
