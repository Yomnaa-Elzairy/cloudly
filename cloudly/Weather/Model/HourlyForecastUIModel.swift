//
//  HourlyForecastUIModel.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//
import Foundation

struct HourlyForecastUIModel: Identifiable {

    let id = UUID()

    let hour: String

    let temperature: String

    let iconURL: String
}
