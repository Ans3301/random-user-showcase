//
//  ProfileViewModel.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 25.09.2025.
//

import Combine
import Foundation
import os

final class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var theme: Theme?

    private var cancellables = Set<AnyCancellable>()

    private let apiService = APIService()

    init() {
        $user
            .compactMap { $0 }
            .map { ThemeManager.theme(user: $0) }
            .sink { [weak self] theme in
                self?.theme = theme
            }
            .store(in: &cancellables)
    }

    func fetchUser() {
        Task {
            do {
                let user = try await apiService.fetchRandomUser()
                await MainActor.run {
                    self.user = user
                }
            } catch {
                Logger.mainLogger.error("Failed to fetch User: \(error.localizedDescription, privacy: .public)")
            }
        }
    }
}
