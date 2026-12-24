//
//  HomeViewModelTests.swift
//  RetailBankingTests
//
//  Created by Raju on 24/12/26.
//

import XCTest
@testable import RetailBanking

struct MockCustomerRepository: CustomerRepository {

    let shouldSucceed: Bool

    func fetchCustomer() async throws -> Customer {

        if shouldSucceed {

            return Customer(
                id: 1,
                name: "John Smith",
                username: "john",
                email: "john@example.com"
            )
        }

        throw NetworkError.invalidResponse
    }
}

@MainActor
final class HomeViewModelTests: XCTestCase {

    func testFetchCustomerSuccess() async {

        let repository = MockCustomerRepository(
            shouldSucceed: true
        )

        let viewModel = HomeViewModel(
            repository: repository
        )

        await viewModel.fetchCustomer()

        XCTAssertEqual(
            viewModel.customer?.name,
            "John Smith"
        )

        XCTAssertNil(viewModel.errorMessage)
    }

    func testFetchCustomerFailure() async {

        let repository = MockCustomerRepository(
            shouldSucceed: false
        )

        let viewModel = HomeViewModel(
            repository: repository
        )

        await viewModel.fetchCustomer()

        XCTAssertNil(viewModel.customer)
        XCTAssertNotNil(viewModel.errorMessage)
    }
}
