//
//  SplashView.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import SwiftUI

struct SplashView: View {

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.16, blue: 0.35)
                .ignoresSafeArea()

            VStack(spacing: 18) {

                // Dummy Banking Logo
                ZStack {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(.white)
                        .frame(width: 100, height: 100)

                    Image(systemName: "building.columns.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(
                            Color(red: 0.04, green: 0.16, blue: 0.35)
                        )
                }

                Text("NOVA BANK")
                    .font(.system(size: 30, weight: .bold))
                    .tracking(3)
                    .foregroundStyle(.white)

                Text("Banking Made Simple")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.75))

                Spacer()
                    .frame(height: 40)

                ProgressView()
                    .tint(.white)

                Text("Secure Banking Experience")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.65))
            }
        }
    }
}
