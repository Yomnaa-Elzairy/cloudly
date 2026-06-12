//
//  WeatherResponse.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation

struct WeatherResponse: Decodable {
    let location: Location
    let current: CurrentWeather
    let forecast: Forecast
}

// MARK: - Location

struct Location: Decodable {
    let name: String
}

// MARK: - Current

struct CurrentWeather: Decodable {
    let tempC: Double
    let humidity: Int
    let pressureMb: Double
    let visKm: Double
    let feelslikeC: Double
    let condition: WeatherCondition

    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case humidity
        case pressureMb = "pressure_mb"
        case visKm = "vis_km"
        case feelslikeC = "feelslike_c"
        case condition
    }
}

// MARK: - Condition

struct WeatherCondition: Decodable {
    let text: String
    let icon: String
}

// MARK: - Forecast

struct Forecast: Decodable {
    let forecastday: [ForecastDay]
}

struct ForecastDay: Decodable {
    let date: String
    let day: Day
    let hour: [Hour]
}

struct Day: Decodable {
    let maxtempC: Double
    let mintempC: Double
    let condition: WeatherCondition

    enum CodingKeys: String, CodingKey {
        case maxtempC = "maxtemp_c"
        case mintempC = "mintemp_c"
        case condition
    }
}

// MARK: - Hourly

struct Hour: Decodable {
    let time: String
    let tempC: Double
    let condition: WeatherCondition

    enum CodingKeys: String, CodingKey {
        case time
        case tempC = "temp_c"
        case condition
    }
}
