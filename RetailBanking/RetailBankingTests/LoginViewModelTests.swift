//
//  LoginViewModelTests.swift
//  RetailBankingTests
//
//  Created by Raju on 24/12/26.
//

import XCTest
@testable import RetailBanking

struct MockAuthenticationRepository: AuthenticationRepository {

    let shouldSucceed: Bool

    func login(credentials: LoginCredentials) async throws -> Bool {

        return shouldSucceed
    }
}

@MainActor
final class LoginViewModelTests: XCTestCase {

    func testLoginWithValidCredentials() async {

        let repository = MockAuthenticationRepository(
            shouldSucceed: true
        )

        let viewModel = LoginViewModel(
            repository: repository
        )

        viewModel.username = "testuser"
        viewModel.password = "Password123"

        let result = await viewModel.login()

        XCTAssertTrue(result)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testLoginWithInvalidCredentials() async {

        let repository = MockAuthenticationRepository(
            shouldSucceed: false
        )

        let viewModel = LoginViewModel(
            repository: repository
        )

        viewModel.username = "wronguser"
        viewModel.password = "wrongpassword"

        let result = await viewModel.login()

        XCTAssertFalse(result)

        XCTAssertEqual(
            viewModel.errorMessage,
            "Invalid username or password."
        )
    }

    func testLoginWithEmptyUsername() async {

        let repository = MockAuthenticationRepository(
            shouldSucceed: true
        )

        let viewModel = LoginViewModel(
            repository: repository
        )

        viewModel.username = ""
        viewModel.password = "Password123"

        let result = await viewModel.login()

        XCTAssertFalse(result)
        XCTAssertEqual(
            viewModel.errorMessage,
            "Please enter username."
        )
    }
}
