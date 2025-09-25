//
//  ProfileSwiftUIView.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 24.09.2025.
//

import SwiftUI

struct ProfileSwiftUIView: View {
    @ObservedObject var viewModel: ProfileViewModel

    var body: some View {
        if let user = viewModel.user {
            Text(user.name.first)
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }
}
