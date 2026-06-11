//
//  SavedLocationStorage.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import Foundation

final class SavedLocationsStorage {

    private let key = "saved_locations"

    func save(city: String) {

        var locations = load()

        if locations.contains(where: { $0.cityName == city }) {
            return
        }

        locations.append(
            SavedLocation(
                cityName: city
            )
        )

        persist(locations)
    }

    func load() -> [SavedLocation] {

        guard let data = UserDefaults.standard.data(
            forKey: key
        ) else {
            return []
        }

        return (
            try? JSONDecoder().decode(
                [SavedLocation].self,
                from: data
            )
        ) ?? []
    }

    func remove(city: String) {

        var locations = load()

        locations.removeAll {
            $0.cityName == city
        }

        persist(locations)
    }

    private func persist(
        _ locations: [SavedLocation]
    ) {

        guard let data = try? JSONEncoder().encode(
            locations
        ) else {
            return
        }

        UserDefaults.standard.set(
            data,
            forKey: key
        )
    }
}
