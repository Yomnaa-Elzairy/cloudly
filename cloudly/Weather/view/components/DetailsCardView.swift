//
//  DetailsCardView.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import SwiftUI

struct DetailCardView: View {

    let title: String
    let value: String

    var body: some View {

        VStack(spacing: 12) {

            Text(title)
                .font(.caption)
                .fontWeight(.semibold)

            Text(value)
                .font(.title2)
                .fontWeight(.bold)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 95)
        .background {
            RoundedRectangle(cornerRadius: 24)
                .fill(.ultraThinMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.08),
                                    .white.opacity(0.03)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.4),
                                    .white.opacity(0.1)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                }
        }
    }
}

#Preview {
    DetailCardView(
        title: "Humidity",
        value: "65%"
    )
}
