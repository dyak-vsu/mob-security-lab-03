//
//  UserStorage.swift
//  Lab_03_OS_Security
//
//  Created by Daniil on 22.04.2026.
//

import Foundation
import SwiftData

@Model
final class StoredUser {
    var id: Int
    var name: String
    var username: String
    var email: String
    var phone: String
    var website: String
    var isMalicious: Bool
    var createdAt: Date

    init(
        id: Int,
        name: String,
        username: String,
        email: String,
        phone: String,
        website: String,
        isMalicious: Bool,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.username = username
        self.email = email
        self.phone = phone
        self.website = website
        self.isMalicious = isMalicious
        self.createdAt = createdAt
    }
}


struct UserDTO: Codable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String?
    let website: String?
}
