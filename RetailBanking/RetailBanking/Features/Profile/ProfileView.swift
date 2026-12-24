//
//  ProfileView.swift
//  RetailBanking
//
//  Created by Raju on 24/12/26.
//

import SwiftUI

struct ProfileView: View {

    @ObservedObject var appState: AppState
    @ObservedObject var viewModel: HomeViewModel

    init(
        appState: AppState,
        viewModel: HomeViewModel
    ) {
        self.appState = appState
        self.viewModel = viewModel
    }

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)

                if let customer = viewModel.customer {

                    Text(customer.name)
                        .font(.title2.bold())

                    Text(customer.username)
                    Text(customer.email)

                } else {

                    Text("Customer information unavailable")
                }

                Button("Logout", role: .destructive) {
                    appState.logout()
                }
            }
            .padding()
            .navigationTitle("Profile")
        }
    }
}
