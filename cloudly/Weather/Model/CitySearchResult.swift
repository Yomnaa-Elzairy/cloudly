//
//  CitySearchResult.swift
//  cloudly
//
//  Created by Yomna on 11/06/2026.
//

import Foundation


struct CitySearchResult: Decodable, Identifiable {

    let id: Int

    let name: String

    let region: String

    let country: String
}
