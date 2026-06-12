//
//  WeatherService.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation

protocol WeatherServiceProtocol {
    func fetchWeather(
        latitude: Double,
        longitude: Double
    ) async throws -> WeatherResponse
    
    func searchCities(
        query: String
    ) async throws -> [CitySearchResult]
    
    func fetchWeather(
        city: String
    ) async throws -> WeatherResponse
}
final class WeatherService: WeatherServiceProtocol {

    private let networkManager: NetworkManagerProtocol
    private let baseURL = "https://api.weatherapi.com/v1"

    init(networkManager: NetworkManagerProtocol) {
        self.networkManager = networkManager
    }

    func fetchWeather(
        latitude: Double,
        longitude: Double
    ) async throws -> WeatherResponse {

        let urlString =
        baseURL +
        "/forecast.json?key=\(APIKey.key)&q=\(latitude),\(longitude)&days=3&aqi=no&alerts=no"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        return try await networkManager.request(
            url: url,
            type: WeatherResponse.self
        )
    }
    
    func searchCities(
        query: String
    ) async throws -> [CitySearchResult] {

        let endpoint =
        "/search.json?key=\(APIKey.key)&q=\(query)"

        guard let url = URL(
            string: baseURL + endpoint
        ) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared
            .data(from: url)

        return try JSONDecoder()
            .decode(
                [CitySearchResult].self,
                from: data
            )
    }
    
    func fetchWeather(
        city: String
    ) async throws -> WeatherResponse {

        let urlString =
        baseURL +
        "/forecast.json?key=\(APIKey.key)&q=\(city)&days=3&aqi=no&alerts=no"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        return try await networkManager.request(
            url: url,
            type: WeatherResponse.self
        )
    }
}
