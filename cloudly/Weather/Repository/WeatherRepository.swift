//
//  WeatherRepository.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation

final class WeatherRepository: WeatherRepositoryProtocol {

    private let service: WeatherServiceProtocol

    init(service: WeatherServiceProtocol) {
        self.service = service
    }

    func fetchWeather(
        latitude: Double,
        longitude: Double
    ) async throws -> WeatherResponse {

        try await service.fetchWeather(
            latitude: latitude,
            longitude: longitude
        )
    }
    func searchCities(
        query: String
    ) async throws -> [CitySearchResult] {

        try await service.searchCities(
            query: query
        )
    }
    
    func fetchWeather(
        city: String
    ) async throws -> WeatherResponse {

        try await service.fetchWeather(
            city: city
        )
    }
}
