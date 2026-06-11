//
//  HourlyForecastRowView.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import SwiftUI

struct HourlyForecastRowView: View {

    let hour: HourlyForecastUIModel

    var body: some View {

        HStack {

            Text(hour.hour)
                .frame(width: 70, alignment: .leading)

            Spacer()

            AsyncImage(url: URL(string: hour.iconURL)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 35, height: 35)

            Spacer()

            Text(hour.temperature)
                .frame(width: 50, alignment: .trailing)
        }
        .frame(height: 45)
    }
}
