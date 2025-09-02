//
//  ProfileVM.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import Foundation
import SwiftData
import Alamofire
import Observation

@Observable
final class ProfileVM: BaseVM {
    var isShowLogoutAlert = false
    var loggedUser: MeModelDataModel?
    
    init() {
        super.init()
        Task { await loadInitialData() }
    }
}

@MainActor
extension ProfileVM {
    private func loadInitialData() async {
        loggedUser =  try? await storageClient.getLoggedUserData().last
    }
    
    func proceedLogout(completion: @escaping CompletionHandler) {
        //MARK: CLEAR ALL COOKIES
        let cstorage = HTTPCookieStorage.shared
        if let cookies = cstorage.cookies {
            for cookie in cookies {
                cstorage.deleteCookie(cookie)
            }
        }
        URLCache.shared.removeAllCachedResponses()
        
        //MARK: LOCAL LOGIN DATA DELETE
        Task {
            await storageClient.clearAllData()
            completion(true , "Logout Successfully")
        }
    }
}
