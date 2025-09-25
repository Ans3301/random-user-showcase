//
//  User.swift
//  random-user-showcase
//
//  Created by Мария Анисович on 25.09.2025.
//

import Foundation

struct Name: Codable {
    let first: String
    let last: String
}

struct Location: Codable {
    let city: String
    let country: String
}

struct Picture: Codable {
    let large: URL?
    let medium: URL?
    let thumbnail: URL?
}

struct Dob: Codable {
    let date: String
}

struct User: Codable {
    let gender: String
    let name: Name
    let location: Location
    let email: String
    let dob: Dob
    let phone: String
    let picture: Picture
}

struct RandomUserAPIResponse: Codable {
    let results: [User]
}
