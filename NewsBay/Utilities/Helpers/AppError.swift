//
//  AppError.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation

enum AppError: Error {
    case message(_ text: String)
    case invalidEmail(message: String = .Warning.invalidEmail)
    case invalidPassword(message: String = .Warning.shortPassword)
    case mismatchingPasswords(message: String = .Warning.mismatchingPasswords)
    case noInternet(message: String = .Warning.noInternet)
}
