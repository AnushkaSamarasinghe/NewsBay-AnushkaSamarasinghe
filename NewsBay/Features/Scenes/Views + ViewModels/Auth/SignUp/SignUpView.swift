//
//  SignUpView.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-09-02.
//

import SwiftUI

struct SignUpView: View {
    // MARK: - PROPERTIES
    @EnvironmentObject var router: Router
    @Bindable var vm = SignUpVM()
    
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
                    .frame(width: UIScreen.main.bounds.width, height: 200)
                
                VStack(spacing: 0) {
                    Image(.notesPaper)
                    
                    Text("NewsBay")
                        .font(.lexendDeca(.semiBold, size: 22))
                        .foregroundStyle(Color.whiteColor)
                }//: VStack
                .padding(.bottom, 25)
                .offset(y: vm.hasAnimationsAppeared ? 0 : UIScreen.main.bounds.height)
                .opacity(vm.hasAnimationsAppeared ? 1 : 0)
                .animation(.smooth(duration: 1.0, extraBounce: 0).delay(0.5), value: vm.hasAnimationsAppeared)
            }//: ZStack
            .animation(.smooth(duration: 1.0, extraBounce: 0).delay(0), value: vm.hasAnimationsAppeared)
            
            VStack(alignment: .center, spacing: 20) {
                Text("Sign Up")
                    .font(.lexendDeca(.semiBold, size: 22))
                    .foregroundStyle(Color.onSurfaceColor)
                    .padding(.top, 30)
                    .padding(.bottom, 10)
                
                // Email Input
                EmailField(email: $vm.username)
                
                // Password Input
                PasswordField(password: $vm.password)
                
                VStack(spacing: 20) {
                    // Sign up Button
                    CommonButton(title: "Sign Up") {
                        /// Signup button actionn
                    }
                    
                    Text("or")
                        .font(.lexendDeca(.light, size: 16))
                        .foregroundStyle(Color.secondaryColor)
                    
                    // Google Register Button
                    SecondaryButton(title: "Sign Up with Google") {
                        /// with Google Auth implementations
                    }
                }
                .padding(.top, 20)
                
                HStack {
                    Text("Are you member?")
                        .font(.lexendDeca(.regular, size: 14))
                        .foregroundStyle(Color.secondaryColor)
                    
                    // Login Button
                    Button {
                        /// Navigate to Login View
                        router.navigate(to: .login)
                    } label: {
                        Text("Login")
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
    SignUpView()
}
