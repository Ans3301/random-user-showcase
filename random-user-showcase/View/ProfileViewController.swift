//
//  ViewController.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 24.09.2025.
//

import SwiftUI
import UIKit

final class ProfileViewController: UIViewController {
    private let viewModel = ProfileViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        setupProfileSwiftUIView()

        viewModel.fetchUser()
    }

    private func setupProfileSwiftUIView() {
        let profileSwiftUIView = ProfileSwiftUIView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: profileSwiftUIView)
        addChild(hostingController)
        hostingController.view.frame = view.bounds
        view.addSubview(hostingController.view)
        hostingController.didMove(toParent: self)
    }
}
