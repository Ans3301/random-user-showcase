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
            Color(UIColor.systemBackground)
                .ignoresSafeArea()

            if let user = viewModel.user {
                GeometryReader { geo in
                    VStack(spacing: 24) {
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
                            .foregroundColor(.gray)

                        Text(user[selectedInfo])
                            .font(.largeTitle)
                            .bold()
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)

                        HStack(spacing: 30) {
                            ForEach(InfoType.allCases, id: \.self) { type in
                                VStack(spacing: 6) {
                                    Image(systemName: type.iconName)
                                        .font(.system(size: 30))
                                        .foregroundColor(type == selectedInfo ? .green : .gray)
                                        .onTapGesture {
                                            withAnimation(.spring()) {
                                                selectedInfo = type
                                            }
                                        }

                                    Rectangle()
                                        .frame(width: 24, height: 3)
                                        .foregroundColor(type == selectedInfo ? .green : .clear)
                                        .cornerRadius(2)
                                }
                            }
                        }
                        .padding(.horizontal, 30)
                        .padding(.top, 30)
                    }
                    .frame(maxWidth: .infinity)
                    .position(x: geo.size.width / 2, y: geo.size.height / 2)
                }
            } else {
                ProgressView("Loading")
            }
        }
    }
}
