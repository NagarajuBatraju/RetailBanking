//
//  RetailBankingApp.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import SwiftUI

@main
struct RetailBankingApp: App {

    @StateObject private var appState = AppState()

    @State private var showSplash = true

    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {

            Group {
                if showSplash {

                    SplashView()

                } else if appState.isAuthenticated {

                    MainTabView(
                        appState: appState,
                        container: container
                    )

                } else {

                    LoginView(
                        viewModel: LoginViewModel(
                            repository: container.authenticationRepository
                        ),
                        appState: appState
                    )
                }
            }
            .task {
                try? await Task.sleep(
                    nanoseconds: 2_000_000_000
                )

                showSplash = false
            }
        }
    }
}
