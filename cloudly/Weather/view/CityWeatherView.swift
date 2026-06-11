//
//  CityWeatherView.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import SwiftUI

struct CityWeatherView: View {

    let cityName: String

    @StateObject private var viewModel: WeatherViewModel

    init(
        cityName: String,
        viewModel: WeatherViewModel
    ) {
        self.cityName = cityName

        _viewModel = StateObject(
            wrappedValue: viewModel
        )
    }

    var body: some View {

        ZStack {

            WeatherBackgroundView()

            if viewModel.isLoading {

                VStack(spacing: 16) {

                    ProgressView()

                    Text("Loading weather...")
                }

            } else if let error = viewModel.errorMessage {

                ContentUnavailableView(
                    "Unable to Load Weather",
                    systemImage: "wifi.slash",
                    description: Text(error)
                )

            } else if let weather = viewModel.weatherUIModel {

                WeatherContentView(
                    weather: weather
                )
                .padding()
                .foregroundStyle(AppTheme.textColor)
            }
        }
        .task {

            await viewModel.fetchWeather(
                city: cityName
            )
        }
    }
}
#Preview {

    let container = AppContainer()

    NavigationStack {

        CityWeatherView(
            cityName: "London",
            viewModel: WeatherViewModel(
                repository: container.weatherRepository
            )
        )
    }
}
