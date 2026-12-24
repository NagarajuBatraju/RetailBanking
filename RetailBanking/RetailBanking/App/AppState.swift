//
//  AppState.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation
internal import Combine

@MainActor
final class AppState: ObservableObject {

    @Published var isAuthenticated = false

    func login() {
        isAuthenticated = true
    }

    func logout() {
        isAuthenticated = false
    }
}
