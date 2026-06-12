//
//  ForecastRowView.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import SwiftUI

struct ForecastRowView: View {

    let day: ForecastDayUIModel

    var body: some View {

        HStack {

            Text(day.day)
                .font(.body)
                .frame(width: 60, alignment: .leading)

            Spacer()

            AsyncImage(url: URL(string: day.iconURL)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 40, height: 40)

            Spacer()

            Text("\(day.minTemp) - \(day.maxTemp)")
                .frame(width: 90, alignment: .trailing)
        }
        .frame(height: 35)
    }
}
#Preview {
    ForecastRowView(day: ForecastDayUIModel(day: "Today", iconURL: "hey", minTemp: "25", maxTemp: "30"))
}
