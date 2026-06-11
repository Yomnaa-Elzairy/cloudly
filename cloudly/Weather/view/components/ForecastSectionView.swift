//
//  ForecastSectionView.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import SwiftUI

struct ForecastSectionView: View {
    let forecast : [ForecastDayUIModel]
    let hourlyForecast : [HourlyForecastUIModel]
    var body: some View {

        VStack(alignment: .leading,spacing: 8) {
            var upcomingHours: [HourlyForecastUIModel] {

                let currentHour = Calendar.current.component(
                    .hour,
                    from: Date()
                )

                return hourlyForecast.dropFirst(currentHour).map { $0 }
            }
            if(AppTheme.isMorning){
                Text("3-DAY FORECAST")
                    .font(.caption)
                    .fontWeight(.semibold)
                .padding(.leading,30)}
            else {Text("3-DAY FORECAST")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .shadow(color: .black.opacity(0.6), radius: 3)
                .padding(.leading,30)}

            VStack {

                Divider()
                    .overlay(Color.black).frame(height: 2)

                ForEach(forecast) { day in

                    NavigationLink {

                        HourlyForecastView(
                            forecast: upcomingHours
                        )

                    } label: {

                        ForecastRowView(day: day)
                    }

                    Divider()
                        .overlay(Color.black).frame(height: 2)
                }
            }
            .padding(.horizontal, 30)
        }
        .padding()
    }
}

//#Preview {
//    ForecastSectionView()
//}
