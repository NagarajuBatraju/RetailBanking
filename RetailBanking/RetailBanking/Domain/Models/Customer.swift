//
//  Customer.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

nonisolated struct Customer: Codable, Identifiable, Sendable {

    let id: Int
    let name: String
    let username: String
    let email: String
}
