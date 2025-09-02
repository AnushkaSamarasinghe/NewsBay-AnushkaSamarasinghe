//
//  BaseVM.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation
import Alamofire
import SwiftyJSON
import Observation

@Observable
class BaseVM: LoadingIndicatorDelegate, AlertShowable {
    var alertTitle: String = ""
    var alertMessage: String = ""
    var isAlertShown: Bool = false
    var isAlertShownRegisterd: Bool = false
    
    // Dependencies
    var networkingClient: NetworkingClient
    var storageClient: StorageClient

    init(networkingClient: NetworkingClient = AFWrapper.shared,
         storageClient: StorageClient = SwiftDataHandler.shared) {
        self.networkingClient = networkingClient
        self.storageClient = storageClient
    }
}

extension BaseVM {
    func showNoInternetAlert() {
        showAlert(title: .Error, message: .NoInternet)
    }
}

extension BaseVM {
    func checkInternetConnection() throws {
        guard Reachability.isInternetAvailable() else {
            throw AppError.noInternet()
        }
    }
}

extension BaseVM {
    func showSuccessLogger(message: String) {
        Logger.log(logType: .success, message: message)
    }
    
    func showErrorLogger(message: String) {
        Logger.log(logType: .error, message: message)
    }
    
    func showWarningLogger(message: String) {
        Logger.log(logType: .warning, message: message)
    }
    
    func showInfoLogger(message: String) {
        Logger.log(logType: .info, message: message)
    }
}
