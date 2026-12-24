//
//  LoginViewModel.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation
internal import Combine

@MainActor
final class LoginViewModel: ObservableObject {

    // MARK: - Input Properties

    @Published var username: String = ""
    @Published var password: String = ""

    // MARK: - Output Properties

    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?

    // MARK: - Dependencies

    private let repository: any AuthenticationRepository

    // MARK: - Initializer

    init(repository: any AuthenticationRepository) {
        self.repository = repository
    }

    // MARK: - Login

    func login() async -> Bool {

        errorMessage = nil

        guard !username.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty else {

            errorMessage = "Please enter username."
            return false
        }

        guard !password.isEmpty else {

            errorMessage = "Please enter password."
            return false
        }

        isLoading = true
        defer {
            isLoading = false
        }

        do {

            let credentials = LoginCredentials(
                username: username,
                password: password
            )

            let success = try await repository.login(
                credentials: credentials
            )

            if !success {
                errorMessage = "Invalid username or password."
            }

            return success

        } catch {

            errorMessage = error.localizedDescription
            return false
        }
    }
}
