//
//  WeatherRepositoryProtocol.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation

protocol WeatherRepositoryProtocol {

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
