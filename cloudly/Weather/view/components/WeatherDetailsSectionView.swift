//
//  WeatherDetailsSectionView.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import SwiftUI

struct WeatherDetailsSectionView: View {
    let weather : WeatherUIModel

    var body: some View {

        LazyVGrid(
            columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ],
            spacing: 16
        ) {

            DetailCardView(
                title: "VISIBILITY",
                value: weather.visibility
            )

            DetailCardView(
                title: "HUMIDITY",
                value: weather.humidity
            )

            DetailCardView(
                title: "FEELS LIKE",
                value: weather.feelsLike
            )

            DetailCardView(
                title: "PRESSURE",
                value: weather.pressure
            )
        }
        .padding()
    }
}
