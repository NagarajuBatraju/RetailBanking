//
//  CardsView.swift
//  RetailBanking
//
//  Created by Raju on 24/12/26.
//

import SwiftUI

struct CardsView: View {

    var body: some View {

        NavigationStack {

            VStack(spacing: 16) {

                Image(systemName: "creditcard.fill")
                    .font(.system(size: 45))
                    .foregroundStyle(.blue)

                Text("My Cards")
                    .font(.title.bold())

                Text("Your card details will appear here.")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Cards")
        }
    }
}
