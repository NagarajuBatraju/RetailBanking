//
//  LoginView.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel: LoginViewModel

    @ObservedObject var appState: AppState

    init(viewModel: LoginViewModel,appState: AppState) {
        _viewModel = StateObject(wrappedValue: viewModel)

        self.appState = appState
    }

    var body: some View {

        NavigationStack {

            VStack(spacing: 24) {

                Image(systemName: "building.columns.fill")
                    .font(.system(size: 55))
                    .foregroundStyle(.blue)

                Text("My Banking")
                    .font(.largeTitle.bold())

                TextField("Username", text: $viewModel.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding()
                    .background(.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                SecureField("Password", text: $viewModel.password)
                    .padding()
                    .background(.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.footnote)
                }

                Button {
                    Task {
                        let success = await viewModel.login()

                        if success {
                            appState.login()
                        }
                    }
                } label: {

                    Group {
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Login")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundStyle(.white)
                    .background(.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(viewModel.isLoading)

                Spacer()
            }
            .padding(24)
            .navigationBarHidden(true)
        }
    }
}
