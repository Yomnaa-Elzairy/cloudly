//
//  WeatherHomeView.swift
//  cloudly
//
//  Created by Yomna on 09/06/2026.
//

import SwiftUI
import CoreLocation

struct WeatherHomeView: View {

    @StateObject private var locationManager = LocationManager()

    @StateObject private var viewModel: WeatherViewModel

    init(viewModel: WeatherViewModel) {
        _viewModel = StateObject(
            wrappedValue: viewModel
        )
    }

    var body: some View {

        ZStack {

            WeatherBackgroundView()

            VStack {

                if viewModel.isLoading {

                    VStack(spacing: 12) {

                        ProgressView()

                        Text("Loading Weather...")
                    }

                } else if let error = viewModel.errorMessage {

                    ContentUnavailableView(
                        "Unable to Load Weather",
                        systemImage: "wifi.slash",
                        description: Text(error)
                    )

                } else if let weather = viewModel.weatherUIModel {

                    HStack {

                        Spacer()

                        NavigationLink {

                            SearchView(
                                viewModel: viewModel.makeSearchViewModel()
                            )

                        } label: {

                            Image(systemName: "magnifyingglass")
                                .font(.title2)
                                .foregroundStyle(AppTheme.textColor)
                        }
                    }
                    .padding(.trailing, 30)

                    WeatherContentView(
                        weather: weather
                    )
                }
            }
            .padding()
            .foregroundStyle(AppTheme.textColor)
            .onAppear {
                locationManager.requestLocation()
            }
            .task(id: locationManager.location) {

                guard let location = locationManager.location else {
                    return
                }

                await viewModel.fetchWeather(
                    latitude: location.coordinate.latitude,
                    longitude: location.coordinate.longitude
                )
            }
        }
    }
}

#Preview {

    let container = AppContainer()

    NavigationStack {

        WeatherHomeView(
            viewModel: WeatherViewModel(
                repository: container.weatherRepository
            )
        )
    }
}
