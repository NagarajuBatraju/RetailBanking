//
//  HomeViewModel.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation
internal import Combine

@MainActor
final class HomeViewModel: ObservableObject {

    // MARK: - Published Properties

    @Published private(set) var customer: Customer?

    @Published private(set) var accounts: [BankAccount] =
        BankAccount.mockAccounts

    @Published private(set) var isLoading: Bool = false

    @Published private(set) var errorMessage: String?

    // MARK: - Dependencies

    private let repository: any CustomerRepository

    // MARK: - Initializer

    init(repository: any CustomerRepository) {
        self.repository = repository
    }

    // MARK: - Fetch Customer

    func fetchCustomer() async {

        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {

            let fetchedCustomer = try await repository.fetchCustomer()

            customer = fetchedCustomer

        } catch {

            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Refresh

    func refresh() async {
        await fetchCustomer()
    }
}
