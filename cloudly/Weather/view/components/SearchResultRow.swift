//
//  SearchResultRow.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import SwiftUI

struct SearchResultRow: View {

    let city: CitySearchResult
    let onSave: () -> Void

    var body: some View {

        HStack {

            Image(systemName: "location.fill")

            VStack(alignment: .leading) {

                Text(city.name)

                Text(city.country)
                    .font(.caption)
                    .opacity(0.7)
            }

            Spacer()

            Button(action: onSave) {

                Image(systemName: "plus.circle.fill")
                    .font(.title2)
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 16
            )
        )
    }
}

//#Preview {
//
//    SearchResultRow(
//        city: CitySearchResult(
//            id: 1,
//            name: "Cairo",
//            region: "Cairo",
//            country: "Egypt",
//            lat: 30.04,
//            lon: 31.23,
//            url: "cairo-egypt"
//        ),
//        onSave: {}
//    )
//}
