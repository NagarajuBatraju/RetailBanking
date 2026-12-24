//
//  BankAccount.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

struct BankAccount: Identifiable, Sendable {
    let id: UUID
    let accountType: String
    let maskedNumber: String
    let balance: Double
    let currency: String

    init(
        id: UUID = UUID(),
        accountType: String,
        maskedNumber: String,
        balance: Double,
        currency: String = "GBP"
    ) {
        self.id = id
        self.accountType = accountType
        self.maskedNumber = maskedNumber
        self.balance = balance
        self.currency = currency
    }

    static let mockAccounts: [BankAccount] = [
        BankAccount(
            accountType: "Current Account",
            maskedNumber: "**** 1234",
            balance: 5250
        ),
        BankAccount(
            accountType: "Savings Account",
            maskedNumber: "**** 5678",
            balance: 12750
        ),
        BankAccount(
            accountType: "Credit Card",
            maskedNumber: "**** 9012",
            balance: 1200
        )
    ]
}
