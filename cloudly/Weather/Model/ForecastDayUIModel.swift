//
//  ForecastDayUIModel.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import Foundation
import Foundation

struct ForecastDayUIModel: Identifiable {

    let id = UUID()

    let day: String

    let iconURL: String

    let minTemp: String

    let maxTemp: String
}
