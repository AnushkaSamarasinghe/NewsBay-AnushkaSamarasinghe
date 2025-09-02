//
//  ProfileView.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct ProfileView: View {
    
    @EnvironmentObject var router: Router
    @Bindable var vm = ProfileVM()
    
    var body: some View {
        VStack {
            NavBar(title: "Profile") {}
            VStack(spacing: 20) {
                ProfileIcon(firstName: vm.loggedUser?.firstName ?? "",
                            lastName: vm.loggedUser?.lastName ?? "",
                            fontSize: 28,
                            backgroundColor: .primary1Color,
                            fontColor: .whiteColor,
                            width: 96,
                            height: 97,
                            isShowImagePickerIcon: true,
                            imagePickerButtonAction: {} /// Image Picker Button
                )
                
                Text("\(vm.loggedUser?.firstName ?? "") \(vm.loggedUser?.lastName ?? "")")
                    .font(.lexendDeca(.semiBold, size: 20))
                    .foregroundStyle(Color.onSurfaceColor)
                
                VStack(alignment: .leading, spacing: 4) {
                    ListButtonInProfile(buttonTitle: "Settings", buttonImage: "settings") {}
                    ListButtonInProfile(buttonTitle: "My Friends", buttonImage: "friends") {}
                    ListButtonInProfile(buttonTitle: "My Favourite", buttonImage: "heart-icon") {}
                    ListButtonInProfile(buttonTitle: "Latest Reviews", buttonImage: "rate") {}
                    ListButtonInProfile(buttonTitle: "Followers", buttonImage: "wifi-icon") {}
                    
                    Spacer()
                    
                    ListButtonInProfile(buttonTitle: "Log Out", buttonImage: "power-off", buttonForgroundColor: .criticalColor) {
                        vm.isShowLogoutAlert = true
                    }
                    .padding(.bottom, 80)
                }//: VStack
                .padding(.top, 10)
                
                Spacer()
            }//: VStack
            .padding(.top, 10)
            
            .alert(
                "Confirm",
                isPresented: $vm.isShowLogoutAlert,
                actions: {
                    Button("Logout", role: .destructive) { logout() }
                    Button("Cancel", role: .cancel) {}
                },
                message: { Text("Are you sure you want to logout?") }
            )
        }//: VStack
        .withBaseViewMod()
    }
}

#Preview {
    ProfileView()
}

// processWithLogout function
extension ProfileView {
    private func logout(){
        vm.startLoading()
        vm.proceedLogout() { success, _ in
            vm.stopLoading()
            if success{
                router.navigateToRoot()
                vm.showSuccessLogger(message: "❌ Logout Success ❌")
            } else {
                vm.showErrorLogger(message: "Logout Error")
            }
        }
    }
}
