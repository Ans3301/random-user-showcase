//
//  InfoType..swift
//  random-user-showcase
//
//  Created by Мария Анисович on 29.09.2025.
//

enum InfoType: CaseIterable {
    case name, email, birthday, location, phone, password

    var iconName: String {
        switch self {
            case .name:
                return "person.circle"
            case .email:
                return "envelope"
            case .birthday:
                return "calendar"
            case .location:
                return "mappin.and.ellipse"
            case .phone:
                return "phone"
            case .password:
                return "lock"
        }
    }

    var title: String {
        switch self {
            case .name:
                return "Hi, My name is"
            case .email:
                return "My email address is"
            case .birthday:
                return "My birthday is"
            case .location:
                return "My address is"
            case .phone:
                return "My phone number is"
            case .password:
                return "My password is"
        }
    }
}
