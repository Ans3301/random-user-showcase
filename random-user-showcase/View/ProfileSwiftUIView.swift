//
//  ProfileSwiftUIView.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 24.09.2025.
//

import SwiftUI

struct ProfileSwiftUIView: View {
    @ObservedObject var viewModel: ProfileViewModel

    @State private var selectedInfo: InfoType = .name

    var body: some View {
        ZStack {
            if let theme = viewModel.theme {
                LinearGradient(
                    gradient: Gradient(colors: theme.backgroundGradient),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            } else {
                Color(UIColor.systemBackground).ignoresSafeArea()
            }

            if let user = viewModel.user, let theme = viewModel.theme {
                VStack {
                    Button {
                        withAnimation(.spring()) {
                            viewModel.fetchUser()
                        }
                    } label: {
                        Text("New User")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(theme.accent)
                            .clipShape(Capsule())
                    }
                    .padding(.top, 50)

                    Spacer()

                    AsyncImage(url: user.picture.large) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Color.gray.opacity(0.2)
                    }
                    .frame(width: 160, height: 160)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 5))
                    .shadow(radius: 8)

                    Text(selectedInfo.title)
                        .font(.title3)
                        .foregroundColor(theme.icon)

                    Text(user[selectedInfo])
                        .font(.largeTitle)
                        .bold()
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                        .foregroundColor(theme.text)

                    HStack(spacing: 30) {
                        ForEach(InfoType.allCases, id: \.self) { type in
                            VStack(spacing: 6) {
                                Image(systemName: type.iconName)
                                    .font(.system(size: 30))
                                    .foregroundColor(type == selectedInfo ? theme.accent : theme.icon)
                                    .scaleEffect(type == selectedInfo ? 1.2 : 1.0)
                                    .animation(.spring(response: 0.4, dampingFraction: 0.6), value: selectedInfo)
                                    .onTapGesture {
                                        withAnimation(.spring()) {
                                            selectedInfo = type
                                        }
                                    }

                                Rectangle()
                                    .frame(width: 24, height: 3)
                                    .foregroundColor(type == selectedInfo ? theme.accent : .clear)
                                    .cornerRadius(2)
                                    .animation(.spring(), value: selectedInfo)
                            }
                        }
                    }
                    .padding(.horizontal, 30)
                    .padding(.top, 30)

                    Spacer()
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ProgressView("Loading")
            }
        }
    }
}
