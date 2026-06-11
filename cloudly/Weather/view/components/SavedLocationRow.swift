//
//  SavedLocationRow.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//


import SwiftUI

struct SavedLocationRow: View {

    let cityName: String

    var body: some View {

        HStack {

            Image(systemName: "location.fill")

            Text(cityName)
                .font(.headline)

            Spacer()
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

#Preview {
    SavedLocationRow(
        cityName: "Cairo"
    )
}
