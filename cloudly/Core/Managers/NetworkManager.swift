//
//  NetworkManager.swift
//  cloudly
//
//  Created by Yomna on 10/06/2026.
//

import Foundation

protocol NetworkManagerProtocol {
    func request<T: Decodable>(
        url: URL,
        type: T.Type
    ) async throws -> T
}

final class NetworkManager: NetworkManagerProtocol {

    func request<T: Decodable>(
        url: URL,
        type: T.Type
    ) async throws -> T {

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}
