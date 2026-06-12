//
//  HourlyForecastView.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import SwiftUI

import SwiftUI

struct HourlyForecastView: View {

    let forecast: [HourlyForecastUIModel]

    var body: some View {

        ZStack {

            WeatherBackgroundView()

            VStack(alignment: .leading, spacing: 8) {

                ScrollView {

                    VStack(spacing: 0) {

                        ForEach(forecast.indices, id: \.self) { index in

                            HourlyForecastRowView(
                                hour: forecast[index]
                            )

                            if index < forecast.count - 1 {

                                Divider()
                                    .overlay(
                                        AppTheme.textColor.opacity(0.15)
                                    )
                            }
                        }
                    }
                    .padding(.horizontal, 30)
                }
            }
            .foregroundStyle(AppTheme.textColor)
        }
        .navigationTitle("Hourly Forecast").foregroundStyle(AppTheme.textColor)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    HourlyForecastView(
        forecast:[ HourlyForecastUIModel(hour: "7Pm", temperature: "30", iconURL: "ayhaga")]
    )
}
