//
//  AuthenticationRepository.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

protocol AuthenticationRepository: Sendable {
    func login(credentials: LoginCredentials) async throws -> Bool
}
