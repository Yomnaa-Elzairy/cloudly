//
//  cloudlyApp.swift
//  cloudly
//
//  Created by Yomna on 09/06/2026.
//

import SwiftUI

@main
struct cloudlyApp: App {
    private let container = AppContainer()
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                WeatherHomeView(
                    viewModel: WeatherViewModel(
                    repository: container.weatherRepository
                    ))
            }
        }
    }
}
