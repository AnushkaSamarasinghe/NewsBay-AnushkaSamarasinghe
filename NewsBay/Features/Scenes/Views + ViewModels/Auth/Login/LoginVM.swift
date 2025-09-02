//
//  LoginVM.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import Foundation
import Alamofire
import Observation

@Observable
class LoginVM: BaseVM {
   
    var username:String = ""
    var password:String = ""
    var showPassword:Bool = false
    var isOnRememberMe:Bool = false
    
    // : For View Animations
    var hasAnimationsAppeared = false
    
    var dataHandler = SwiftDataHandler.shared
    var user: LoginModelDataModel?
}

extension LoginVM {
    func loginCheck() -> Bool{
        if username.isEmpty{
            self.alertMessage = .UsernameEmpty
            self.alertTitle = .Alert
            self.isAlertShown = true
            
            return false
        } else if password.isEmpty {
            self.alertMessage = .PasswordEmpty
            self.alertTitle = .Alert
            self.isAlertShown = true
            
            return false
        } else if !Validators().nonEmptyValidator(value: username).isSuccess {
            
            self.alertMessage = .InvalidUsername
            self.alertTitle = .Error
            self.isAlertShown = true
            
            return false
        } else if !Validators().isValidPasswordValidator(value: password).isSuccess {
            self.alertMessage = .InvalidPassword
            self.alertTitle = .Error
            self.isAlertShown = true
            
            return false
        }
        return true
    }
}


//MARK: Login API

@MainActor
extension LoginVM {
    // MARK: - Login
    func proceedLoginAPI(completion: @escaping CompletionHandler) async {
        do {
            try checkInternetConnection()
            
            let endpoint = Constant.login
            
            let parameters: [String: Any] = [
                "username": username,
                "password": password,
                "expiresInMins": 30
            ]
            
            let response: LoginResponse = try await networkingClient.request(
                endpoint,
                method: .post,
                parameters: parameters
            )
            
            // Save response into SwiftData
            await storageClient.saveLoginData(login: response)
            
            await fetchProfile()
            await refreshToken()
            
            // Fetch the latest saved login
            if let savedLogin = try? await storageClient.getLoginData().last {
                self.user = savedLogin
            }
            
            completion(true, "Logged in successfully")
            showSuccessLogger(message: "logged in and saved to SwiftData: \(response.username)")
        } catch {
            completion(false, "Login failed")
            showErrorLogger(message: "login failed: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Me
    func fetchProfile() async {
        do {
            guard let loginObj = try await storageClient.getLoginData().last else {
                throw AFWrapperError.requestFailed("No saved login data found.")
            }
            
            let endpoint = Constant.me
            
            let response: MeResponse = try await networkingClient.request(
                endpoint,
                method: .get,
                headers: ["Authorization": "Bearer \(loginObj.accessToken)"]
            )
            
            // Save user profile into SwiftData
            await storageClient.saveMeData(me: response)
            
            showSuccessLogger(message: "profile fetched and saved for: \(response.username)")
        } catch {
            showErrorLogger(message: "fetch profile data failed: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Refresh Token
    func refreshToken() async {
        do {
            guard let loginObj = try await storageClient.getLoginData().last else {
                throw AFWrapperError.requestFailed("No saved refresh token found.")
            }
            
            let endpoint = Constant.refresh
            
            let parameters: [String: Any] = [
                "refreshToken": loginObj.refreshToken,
                "expiresInMins": 30
            ]
            
            let response: RefreshResponse = try await networkingClient.request(
                endpoint,
                method: .post,
                parameters: parameters
            )
            
            // Save new refresh token into SwiftData
            await storageClient.saveRefreshToken(refresh: response)
            
            showSuccessLogger(message: "token refreshed and saved")
        } catch {
            showErrorLogger(message: "refreshed token failed: \(error.localizedDescription)")
        }
    }
}
