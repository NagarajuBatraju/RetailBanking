//
//  AppContainer.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

final class AppContainer {

    let customerRepository: any CustomerRepository

    let authenticationRepository: any AuthenticationRepository

    init() {

        let apiClient = APIClient()

        let customerService = CustomerAPIService(
            apiClient: apiClient
        )

        self.customerRepository = CustomerRepositoryImpl(
            service: customerService
        )

        self.authenticationRepository =
            AuthenticationRepositoryImpl()
    }
}
