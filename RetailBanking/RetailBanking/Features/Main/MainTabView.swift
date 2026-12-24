//
//  MainTabView.swift
//  RetailBanking
//
//  Created by Raju on 24/12/26.
//

import SwiftUI

struct MainTabView: View {

    @ObservedObject var appState: AppState

    @StateObject private var customerViewModel: HomeViewModel

    init(appState: AppState,container: AppContainer) {
        self.appState = appState
        _customerViewModel = StateObject(wrappedValue: HomeViewModel(repository: container.customerRepository))
    }

    var body: some View {

        TabView {

            HomeView(viewModel: customerViewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            PaymentsView()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }

            CardsView()
                .tabItem {
                    Label("Cards", systemImage: "creditcard.fill")
                }

            ProfileView(appState: appState,viewModel: customerViewModel)
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
        }
    }
}
