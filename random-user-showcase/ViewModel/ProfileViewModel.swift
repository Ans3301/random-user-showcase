//
//  ProfileViewModel.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 25.09.2025.
//

import Combine
import Foundation

final class ProfileViewModel: ObservableObject {
    @Published var user: User?

    private let apiService = APIService()

    func fetchUser() {
        Task {
            do {
                let user = try await apiService.fetchRandomUser()
                await MainActor.run {
                    self.user = user
                }
            } catch {
                print("Error: \(error.localizedDescription)")
            }
        }
    }
}
