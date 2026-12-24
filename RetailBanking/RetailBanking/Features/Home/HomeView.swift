//
//  HomeView.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import SwiftUI

struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    customerSection

                    accountsSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Home")
            .refreshable {
                await viewModel.refresh()
            }
            .task {
                if viewModel.customer == nil {
                    await viewModel.fetchCustomer()
                }
            }
        }
    }

    // MARK: - Customer Section

    private var customerSection: some View {
        VStack(alignment: .leading, spacing: 10) {

            Text("Welcome back!")
                .font(.title2.bold())

            if let customer = viewModel.customer {

                Text(customer.name)
                    .font(.title3)
                    .fontWeight(.semibold)

                Text("@\(customer.username)")
                    .foregroundStyle(.secondary)

                Label(
                    customer.email,
                    systemImage: "envelope"
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)

            } else if viewModel.isLoading {

                ProgressView("Loading customer...")
                    .padding(.vertical)

            } else if let error = viewModel.errorMessage {

                Text(error)
                    .foregroundStyle(.red)

                Button("Retry") {
                    Task {
                        await viewModel.fetchCustomer()
                    }
                }
                .buttonStyle(.borderedProminent)

            } else {

                Text("Customer information unavailable")
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.background)
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
    }

    // MARK: - Accounts Section

    private var accountsSection: some View {
        VStack(alignment: .leading, spacing: 16) {

            Text("My Accounts")
                .font(.title2.bold())

            ForEach(viewModel.accounts) { account in
                AccountCardView(account: account)
            }
        }
    }
}
