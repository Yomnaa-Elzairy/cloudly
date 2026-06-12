//
//  AppContainer.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import Foundation

final class AppContainer {

    let networkManager: NetworkManagerProtocol
    let weatherService: WeatherServiceProtocol
    let weatherRepository: WeatherRepositoryProtocol

    init() {

        self.networkManager = NetworkManager()

        self.weatherService = WeatherService(
            networkManager: networkManager
        )

        self.weatherRepository = WeatherRepository(
            service: weatherService
        )
    }
}
