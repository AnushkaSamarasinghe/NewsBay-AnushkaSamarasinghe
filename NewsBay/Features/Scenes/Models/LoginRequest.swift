//
//  LoginRequest.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//


import Foundation
import SwiftData

// MARK: - Login Response
struct LoginResponse: Codable {
    let id: Int
    let username: String
    let email: String
    let firstName: String
    let lastName: String
    let gender: String?
    let image: String?
    let accessToken: String
    let refreshToken: String
}

// MARK: - Me Response
struct MeResponse: Codable {
    let id: Int
    let username: String
    let email: String
    let firstName: String
    let lastName: String
    let gender: String?
    let image: String?
}

// MARK: - Refresh Response
struct RefreshResponse: Codable {
    let accessToken: String
    let refreshToken: String
}



// MARK: - Login Response Persisted
@Model
final class LoginModelDataModel {
    @Attribute(.unique) var id: Int
    var username: String
    var email: String
    var firstName: String
    var lastName: String
    var gender: String?
    var image: String?
    var accessToken: String
    var refreshToken: String
    
    init(id: Int, username: String, email: String, firstName: String, lastName: String, gender: String? = nil, image: String? = nil, accessToken: String, refreshToken: String) {
        self.id = id
        self.username = username
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.gender = gender
        self.image = image
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }
}

// MARK: - Me Response Persisted
@Model
final class MeModelDataModel {
    @Attribute(.unique) var id: Int
    var username: String
    var email: String
    var firstName: String
    var lastName: String
    var gender: String?
    var image: String?
    
    init(id: Int, username: String, email: String, firstName: String, lastName: String, gender: String? = nil, image: String? = nil) {
        self.id = id
        self.username = username
        self.email = email
        self.firstName = firstName
        self.lastName = lastName
        self.gender = gender
        self.image = image
    }
}

// MARK: - Refresh Token Persisted
@Model
final class RefreshTokenModelDataModel {
    var accessToken: String
    var refreshToken: String
    
    init(accessToken: String, refreshToken: String) {
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }
}
