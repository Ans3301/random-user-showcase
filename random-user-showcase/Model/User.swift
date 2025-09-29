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

    var fullName: String {
        return "\(first) \(last)"
    }
}

struct Location: Codable {
    let city: String
    let country: String
    
    var address: String {
        return "\(city), \(country)"
    }
}

struct Login: Codable {
    let password: String
}

struct Picture: Codable {
    let large: URL?
}

struct Dob: Codable {
    let date: String

    var formattedBirthday: String {
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        if let date = isoFormatter.date(from: date) {
            let formatter = DateFormatter()
            formatter.dateFormat = "d MMM yyyy"
            return formatter.string(from: date)
        } else {
            return "Unknown date"
        }
    }
}

struct User: Codable {
    let gender: String
    let name: Name
    let location: Location
    let email: String
    let login: Login
    let dob: Dob
    let phone: String
    let picture: Picture
    
    subscript(infoType: InfoType) -> String {
        switch infoType {
            case .name:
                return name.fullName
            case .email:
                return email
            case .birthday:
                return dob.formattedBirthday
            case .location:
                return location.address
            case .phone:
                return phone
            case .password:
                return login.password
        }
    }
}

struct RandomUserAPIResponse: Codable {
    let results: [User]
}
