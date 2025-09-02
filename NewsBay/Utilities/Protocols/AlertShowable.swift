//
//  AlertShowable.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation
import SwiftUI

protocol AlertShowable: AnyObject {
    var alertTitle: String { get set }
    var alertMessage: String { get set }
    var isAlertShown: Bool { get set }
    var isAlertShownRegisterd: Bool { get set }
    
    func showAlert(title: String, message: String)
    func showErrorAlert(message: String)
}

extension AlertShowable {
    func showAlert(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        isAlertShown = true
    }
    func showAlertRegisterd(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        isAlertShownRegisterd = true
    }
    func showErrorAlert(message: String) {
        alertTitle = "Error"
        alertMessage = message
        isAlertShown = true
    }
}
