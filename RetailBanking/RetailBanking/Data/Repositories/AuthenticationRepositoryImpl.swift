//
//  AuthenticationRepositoryImpl.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

struct AuthenticationRepositoryImpl: AuthenticationRepository {

    func login(
        credentials: LoginCredentials
    ) async throws -> Bool {

        return credentials.username == "testuser"
            && credentials.password == "Password123"
    }
}
