//
//  APIService.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 25.09.2025.
//

import Foundation

final class APIService {
    func fetchRandomUser() async throws -> User {
        guard let url = URL(string: "https://randomuser.me/api/") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        guard let user = try JSONDecoder().decode(RandomUserAPIResponse.self, from: data).results.first else {
            throw URLError(.cannotDecodeRawData)
        }

        return user
    }
}
