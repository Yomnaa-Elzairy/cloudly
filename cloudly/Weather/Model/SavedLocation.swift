//
//  SavedLocation.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import Foundation

struct SavedLocation: Codable, Identifiable {

    let id = UUID()

    let cityName: String
}
