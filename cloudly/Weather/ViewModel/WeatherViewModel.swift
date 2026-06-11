//
//  WeatherViewModel.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation
import Combine

@MainActor
final class WeatherViewModel: ObservableObject {

    @Published private(set) var weatherUIModel: WeatherUIModel?

    @Published var isLoading = false

    @Published var errorMessage: String?

    private let repository: WeatherRepositoryProtocol

    init(repository: WeatherRepositoryProtocol) {
        self.repository = repository
    }

    func makeSearchViewModel() -> SearchViewModel {

        SearchViewModel(
            repository: repository,
            storage: SavedLocationsStorage()
        )
    }

    func makeCityWeatherViewModel() -> WeatherViewModel {

        WeatherViewModel(
            repository: repository
        )
    }

    func fetchWeather(
        latitude: Double,
        longitude: Double
    ) async {

        isLoading = true
        errorMessage = nil

        do {

            let response = try await repository.fetchWeather(
                latitude: latitude,
                longitude: longitude
            )

            weatherUIModel = WeatherMapper.map(
                response: response
            )

            errorMessage = nil

        } catch {

            weatherUIModel = nil
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func fetchWeather(
        city: String
    ) async {

        isLoading = true
        errorMessage = nil

        do {

            let response = try await repository.fetchWeather(
                city: city
            )

            weatherUIModel = WeatherMapper.map(
                response: response
            )

            errorMessage = nil

        } catch {

            weatherUIModel = nil
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
