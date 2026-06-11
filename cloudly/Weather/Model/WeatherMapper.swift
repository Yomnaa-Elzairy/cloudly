//
//  WeatherMapper.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation

enum WeatherMapper {

    static func map(
        response: WeatherResponse
    ) -> WeatherUIModel {

        let today = response.forecast.forecastday[0]
        let forecast = response.forecast.forecastday.enumerated().map {

            index,
            forecastDay in

            ForecastDayUIModel(

                day: forecastTitle(
                    index: index,
                    date: forecastDay.date
                ),

                iconURL: "https:\(forecastDay.day.condition.icon)",

                minTemp: "\(Int(forecastDay.day.mintempC))°",

                maxTemp: "\(Int(forecastDay.day.maxtempC))°"
            )
        }
        let hourlyForecast = response
            .forecast
            .forecastday[0]
            .hour
            .map {

                HourlyForecastUIModel(

                    hour: formatHour(
                        $0.time
                    ),

                    temperature: "\(Int($0.tempC))°",

                    iconURL: "https:\($0.condition.icon)"
                )
            }

        return WeatherUIModel(
            cityName: response.location.name,
            temperature: "\(Int(response.current.tempC))°",
            condition: response.current.condition.text,
            icon: "https:\(response.current.condition.icon)",
            maxTemp: "\(Int(today.day.maxtempC))°",
            minTemp: "\(Int(today.day.mintempC))°",
            humidity: "\(response.current.humidity)%",
            visibility: "\(Int(response.current.visKm)) km",
            pressure: "\(Int(response.current.pressureMb)) hPa",
            feelsLike: "\(Int(response.current.feelslikeC))°",
            forecast: forecast,
            hourlyForecast: hourlyForecast
        )
    }
    private static func forecastTitle(
        index: Int,
        date: String
    ) -> String {

        switch index {

        case 0:
            return "Today"

        default:

            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"

            guard let parsedDate = formatter.date(
                from: date
            ) else {
                return date
            }

            formatter.dateFormat = "EEE"

            return formatter.string(
                from: parsedDate
            )
        }
    }
    private static func formatHour(
        _ time: String
    ) -> String {

        let input = DateFormatter()

        input.dateFormat = "yyyy-MM-dd HH:mm"

        guard let date = input.date(
            from: time
        ) else {
            return time
        }

        let output = DateFormatter()

        output.dateFormat = "h a"

        return output.string(from: date)
    }
}
