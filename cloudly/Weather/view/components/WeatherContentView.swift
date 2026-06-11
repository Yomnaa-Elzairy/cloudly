//
//  WeatherContentView.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import SwiftUI

struct WeatherContentView: View {

    let weather: WeatherUIModel

    var body: some View {

        VStack {

            TopSectionView(
                weather: weather
            )

            Spacer()

            ForecastSectionView(
                forecast: weather.forecast,
                hourlyForecast: weather.hourlyForecast
            )

            Spacer()

            WeatherDetailsSectionView(
                weather: weather
            )
        }
    }
}

