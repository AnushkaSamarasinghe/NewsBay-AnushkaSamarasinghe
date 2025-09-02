//
//  Localizing.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation
import SwiftUI

extension String {
    enum Warning {
        static let passwordAlradyUsed = "This password has already been used. Please choose a different one."
        static let passwordRequiresNumber = "Password must contain at least one number"
        static let passwordRequiresLetter = "Password must contain at least one letter"
        static let invalidEmail = NSLocalizedString("Invalid email address.", comment: "")
        static let mismatchingPasswords = NSLocalizedString("The password you have entered do not match", comment: "")
        static let shortPassword = NSLocalizedString("Password should be at least 8 characters.", comment: "")
        static let noInternet = NSLocalizedString("Internet connection offline.", comment: "")
    }
    static let Alert = NSLocalizedString("Alert", comment: "")
    static let Error = NSLocalizedString("Error", comment: "")
    static let Incomplete = NSLocalizedString("Incomplete", comment: "")
    static let Success = NSLocalizedString("Success", comment: "")
    static let Failed = NSLocalizedString("Failed", comment: "")
    static let ErrorCorrupted = NSLocalizedString("Error is corrupted.", comment: "")
    static let Registered = NSLocalizedString("Email Registered", comment: "")
    
    static let MissingData = NSLocalizedString("Missing data in the request.", comment: "")
    static let NoInternet = NSLocalizedString("Internet connection offline.", comment: "")
    
    static let NameEmpty = NSLocalizedString("Please enter name.", comment: "")
    static let FullNameEmpty = NSLocalizedString("Please enter fullname.", comment: "")
    static let FirstNameEmpty = NSLocalizedString("Please enter first name.", comment: "")
    static let LastNameEmpty = NSLocalizedString("Please enter last name.", comment: "")
    static let UsernameEmpty = NSLocalizedString("Please enter preferred name.", comment: "")
    static let EmailEmpty = NSLocalizedString("Please enter email address.", comment: "")
    static let PasswordEmpty = NSLocalizedString("Please enter password.", comment: "")
    static let validEmail = NSLocalizedString("Valid Email Required", comment: "")
    static let validUsername = NSLocalizedString("Valid Username Required", comment: "")

    static let InvalidUsername = NSLocalizedString("Invalid username.", comment: "")
    static let InvalidEmail = NSLocalizedString("Please enter a valid email address.", comment: "")
    static let InvalidPassword = NSLocalizedString("Invalid password.", comment: "")
    
    static let InvalidUrl = NSLocalizedString("Invalid url.", comment: "")
}
