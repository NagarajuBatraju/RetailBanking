//
//  CustomerRepository.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

protocol CustomerRepository: Sendable {
    func fetchCustomer() async throws -> Customer
}
