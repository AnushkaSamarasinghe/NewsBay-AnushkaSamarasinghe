//
//  LoginView.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct LoginView: View {
    // MARK: - PROPERTIES
    @EnvironmentObject var router: Router
    @Bindable var vm = LoginVM()
    
    var body: some View {
        // MARK: - BODY
        VStack(spacing: 0) {
            ZStack(alignment: .bottom) {
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.gradiantColor1, Color.gradiantColor2]),
                            startPoint: .top, endPoint: .bottom
                        )
                    )
                    .frame(width: UIScreen.main.bounds.width, height: 308)
                
                VStack(spacing: 0) {
                    Image(.notesPaper)
                    
                    Text("NewsBay")
                        .font(.lexendDeca(.semiBold, size: 22))
                        .foregroundStyle(Color.whiteColor)
                }//: VStack
                .padding(.bottom, 25)
                .offset(y: vm.hasAnimationsAppeared ? 0 : UIScreen.main.bounds.height)
                .opacity(vm.hasAnimationsAppeared ? 1 : 0)
                .animation(.smooth(duration: 1.0, extraBounce: 0).delay(0.7), value: vm.hasAnimationsAppeared)
            }//: ZStack
            .animation(.smooth(duration: 1.0, extraBounce: 0).delay(0), value: vm.hasAnimationsAppeared)
            
            VStack(alignment: .center, spacing: 20) {
                Text("Welcome Back")
                    .font(.lexendDeca(.semiBold, size: 22))
                    .foregroundStyle(Color.onSurfaceColor)
                    .padding(.top, 30)
                    .padding(.bottom, 10)
                
                // Email Input
                EmailField(email: $vm.username)
                
                // Password Input
                PasswordField(password: $vm.password)
                
                HStack {
                    // Remember me Button
                    Toggle(isOn: $vm.isOnRememberMe) {
                        Text("Remember Me")
                    }
                    .toggleStyle(CheckboxStyle())
                    .font(.lexendDeca(.light, size: 12))
                    .foregroundColor(Color.secondaryColor)
                    
                    Spacer()
                    
                    // ForgotPassword Button
                    Button {
                        /// Navigate to Forgot Password View
                    } label: {
                        Text("Forgot Password ?")
                            .font(.lexendDeca(.light, size: 12))
                            .foregroundColor(Color.primary1Color)
                    }
                }
                .padding(.vertical, 5)
                
                VStack(spacing: 20) {
                    // Login Button
                    CommonButton(title: "Login") {
                        Task { await loginApiCall() }
                    }
                    
                    Text("or")
                        .font(.lexendDeca(.light, size: 16))
                        .foregroundStyle(Color.secondaryColor)
                    
                    // Google Login Button
                    SecondaryButton(title: "Login with Google") {
                        /// with Google Auth implementations
                    }
                }
                
                HStack {
                    Text("Not a member?")
                        .font(.lexendDeca(.regular, size: 14))
                        .foregroundStyle(Color.secondaryColor)
                    
                    // Sign up Button
                    Button {
                        /// Navigate to Sign up View
                        router.navigate(to: .signup)
                    } label: {
                        Text("Sign up")
                            .font(.lexendDeca(.medium, size: 14))
                            .foregroundColor(Color.primary1Color)
                    }
                }
                
            }//: VStack
            .task {
                withAnimation{ vm.hasAnimationsAppeared = true }
            }
            .padding(.horizontal, 32)
            .opacity(vm.hasAnimationsAppeared ? 1 : 0)
            .animation(.smooth(duration: 1.2, extraBounce: 0).delay(0.8), value: vm.hasAnimationsAppeared)
            
            Spacer()
            
            // Alert
            .alert(
                vm.alertTitle,
                isPresented: $vm.isAlertShown,
                actions: { Button("Ok", role: .cancel) {} },
                message: { Text(vm.alertMessage) }
            )
        }//: VStack
        .ignoresSafeArea(.all)
        .withBaseViewMod()
    }
}


#Preview {
    LoginView()
}

// processWithLogIn function
extension LoginView {
    private func loginApiCall() async{
        if !vm.loginCheck(){
            vm.showErrorLogger(message: "Login Validation Error")
            return
        }
        vm.startLoading()
        await vm.proceedLoginAPI() { success, _ in
            vm.stopLoading()
            if success{
                router.navigate(to: .userTabs)
                
                vm.showSuccessLogger(message: "Login Successfully")
            } else {
                vm.showErrorLogger(message: "Login Error")
            }
        }
    }
}
