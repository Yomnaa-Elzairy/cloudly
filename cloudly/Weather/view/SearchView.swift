//
//  SearchView.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//


import SwiftUI

struct SearchView: View {

    @StateObject private var viewModel: SearchViewModel

    init(viewModel: SearchViewModel) {
        _viewModel = StateObject(
            wrappedValue: viewModel
        )
    }

    var body: some View {

        ZStack {

            WeatherBackgroundView()

            VStack(spacing: 20) {

                HStack {

                    Image(systemName: "magnifyingglass")

                    TextField(
                        "Search city...",
                        text: $viewModel.searchText
                    ).foregroundStyle(
                        AppTheme.textColor
                    )
                    .onChange(of: viewModel.searchText) { _, _ in

                        Task {
                            await viewModel.search()
                        }
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(
                    RoundedRectangle(
                        cornerRadius: 16
                    )
                )

                if viewModel.searchText.isEmpty {

                    if viewModel.savedLocations.isEmpty {

                        ContentUnavailableView(
                            "No Saved Locations",
                            systemImage: "location.slash",
                            description: Text(
                                "Search for a city and save it for quick access."
                            )
                        )

                    } else {

                        ScrollView {

                            VStack(
                                alignment: .leading,
                                spacing: 12
                            ) {

                                Text("Saved Locations")
                                    .font(.headline)

                                ForEach(
                                    viewModel.savedLocations
                                ) { location in

                                    NavigationLink {

                                        CityWeatherView(
                                            cityName: location.cityName,
                                            viewModel: viewModel.makeCityWeatherViewModel()
                                        )

                                    } label: {

                                        SavedLocationRow(
                                            cityName: location.cityName
                                        )
                                    }
                                }
                            }
                            .frame(
                                maxWidth: .infinity,
                                alignment: .leading
                            )
                        }
                    }

                } else {

                    if viewModel.isLoading {

                        VStack(spacing: 12) {

                            ProgressView()

                            Text("Searching...")
                        }

                    } else if let error = viewModel.errorMessage {

                        ContentUnavailableView(
                            "Search Failed",
                            systemImage: "wifi.slash",
                            description: Text(error)
                        )

                    } else if viewModel.hasNoResults {

                        ContentUnavailableView(
                            "No Results Found",
                            systemImage: "magnifyingglass",
                            description: Text(
                                "Try searching for another city."
                            )
                        )

                    } else {

                        ScrollView {

                            LazyVStack(
                                spacing: 12
                            ) {

                                ForEach(
                                    viewModel.results
                                ) { city in

                                    NavigationLink {

                                        CityWeatherView(
                                            cityName: city.name,
                                            viewModel: viewModel.makeCityWeatherViewModel()
                                        )

                                    } label: {

                                        SearchResultRow(
                                            city: city
                                        ) {

                                            viewModel.saveLocation(
                                                city: city.name
                                            )

                                            viewModel.searchText = ""
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                Spacer()
            }
            .padding()
        }
        .foregroundStyle(
            AppTheme.textColor
        )
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {

    let container = AppContainer()

    NavigationStack {

        SearchView(
            viewModel: SearchViewModel(
                repository: container.weatherRepository
            )
        )
    }
}
