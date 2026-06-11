//
//  WeatherUIModel.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation

struct WeatherUIModel {

    let cityName: String

    let temperature: String

    let condition: String
    
    let icon : String

    let maxTemp: String

    let minTemp: String

    let humidity: String

    let visibility: String

    let pressure: String

    let feelsLike: String
    
    let forecast : [ForecastDayUIModel]
    
    let hourlyForecast : [HourlyForecastUIModel]
}
