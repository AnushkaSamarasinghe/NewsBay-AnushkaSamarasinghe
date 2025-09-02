//
//  SignUpVM.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-09-02.
//

import Foundation
import Alamofire
import Observation

@Observable
class SignUpVM: BaseVM {
   
    var username:String = ""
    var password:String = ""
    var showPassword:Bool = false
    var isOnRememberMe:Bool = false
    
    // : For View Animations
    var hasAnimationsAppeared = false
    
    var dataHandler = SwiftDataHandler.shared
    var user: LoginModelDataModel?
}
