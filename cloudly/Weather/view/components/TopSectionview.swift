//
//  TopSectionview.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import SwiftUI

struct TopSectionView: View {
    let weather : WeatherUIModel
    var body: some View {
        VStack {

            Text(weather.cityName)
                .font(.title)

            Text(weather.temperature)
                .font(.system(size: 70))

            Text(weather.condition)
                .font(.title3)

            Text("H:\(weather.maxTemp)  L:\(weather.minTemp)")

            AsyncImage(url: URL(string: weather.icon)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }.frame(width: 100,height: 100)
        }
    }
}

//#Preview {
//    TopSectionView(weather: WeatherUIModel(
//        
//    ))
//}
