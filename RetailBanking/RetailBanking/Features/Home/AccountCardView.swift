//
//  AccountCardView.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import SwiftUI

struct AccountCardView: View {

    let account: BankAccount

    private var formattedBalance: String {

        account.balance.formatted(
            .currency(code: account.currency)
        )
    }

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {

                Image(systemName: "building.columns")
                    .foregroundStyle(.blue)

                Text(account.accountType)
                    .font(.headline)

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }

            Text(account.maskedNumber)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Divider()

            HStack {

                Text("Available Balance")

                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Spacer()

                Text(formattedBalance)
                    .font(.title3.bold())
            }
        }
        .padding()
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 5)
    }
}
