//
//  SearchViewModel.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

///
//  SearchViewModel.swift
//  cloudly
//

import Foundation
import Combine

@MainActor
final class SearchViewModel: ObservableObject {

    @Published var searchText = ""

    @Published var results: [CitySearchResult] = []

    @Published var savedLocations: [SavedLocation] = []

    @Published var isLoading = false

    @Published var errorMessage: String?

    private let storage: SavedLocationsStorage

    private let repository: WeatherRepositoryProtocol

    init(
        repository: WeatherRepositoryProtocol,
        storage: SavedLocationsStorage = SavedLocationsStorage()
    ) {
        self.repository = repository
        self.storage = storage

        loadSavedLocations()
    }

    func makeCityWeatherViewModel() -> WeatherViewModel {

        WeatherViewModel(
            repository: repository
        )
    }

    var hasNoResults: Bool {

        !searchText.isEmpty &&
        results.isEmpty &&
        !isLoading &&
        errorMessage == nil
    }

    func search() async {

        guard !searchText
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
        else {

            results = []
            errorMessage = nil

            return
        }

        isLoading = true
        errorMessage = nil

        do {

            results = try await repository.searchCities(
                query: searchText
            )

        } catch {

            results = []
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func loadSavedLocations() {

        savedLocations = storage.load()
    }

    func saveLocation(
        city: String
    ) {

        storage.save(city: city)

        loadSavedLocations()
    }
}
