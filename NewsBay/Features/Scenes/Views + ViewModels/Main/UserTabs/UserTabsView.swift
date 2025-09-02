//
//  UserTabsView.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct UserTabsView: View {
    
    // MARK: - PROPERITY
    @StateObject var vm: UserTabsVM
    @State var hideBar = false
    @State private var isKeyboardVisible = false

    var body: some View {
        ZStack(alignment: .center) {
            VStack {
                switch vm.selectedTab {
                case .home: DashboardView()
                case .topRate: TempFile(viewType: "Top Rate")
                case .news: TempFile(viewType: "News")
                case .chat: TempFile(viewType: "Chat")
                case .profile: ProfileView()
                }
            } //: VStack

            .overlay(
                // Custom Tab Bar..
                UserTabBar()
                    .offset(y: hideBar ? 120 : 20)
                    .opacity(isKeyboardVisible ? 0 : 1)
                , alignment: .bottom
            )
            .onAppear {
                observeKeyboardNotifications()
            }
            .onDisappear {
                NotificationCenter.default.removeObserver(self)
            }
        } //: ZStack
        .environmentObject(vm)
        .navigationBarHidden(true)
    }

    private func observeKeyboardNotifications() {
        NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillShowNotification, object: nil, queue: .main) { _ in
            isKeyboardVisible = true
        }

        NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillHideNotification, object: nil, queue: .main) { _ in
            isKeyboardVisible = false
        }
    }
}

class UserTabsVM: ObservableObject {
    @Published var selectedTab: UserTabType = .home
    @Published var selectedTabString: String = ""

    init(selectedTab: UserTabType?) {
        self.selectedTab = selectedTab ?? .home
        selectedTabString = "Home"
    }
}

enum UserTabType {
    case home, topRate, news, chat, profile
}

private struct UserTabBar: View {
    @EnvironmentObject private var vm: UserTabsVM

    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.white)
                .ignoresSafeArea()
                .frame(height: 84)
                .shadow(color: .surfaceColor, radius: 5, x: 0, y: -10)

            HStack {
                // Tab Button...
                UserTabItem(
                    item: .home,
                    image: "home",
                    title: "Home"
                )
                .onTapGesture {
                    vm.selectedTab = .home
                    vm.selectedTabString = "Home"
                }

                UserTabItem(
                    item: .topRate,
                    image: "rate",
                    title: "Top Rate"
                )
                .onTapGesture {
                    vm.selectedTab = .topRate
                    vm.selectedTabString = "Top Rate"
                }
                UserTabItem(
                    item: .news,
                    image: "news",
                    title: "News"
                )
                .onTapGesture {
                    vm.selectedTab = .news
                    vm.selectedTabString = "News"
                }

                UserTabItem(
                    item: .chat,
                    image: "messenger",
                    title: "Chat"
                )
                .onTapGesture {
                    vm.selectedTab = .chat
                    vm.selectedTabString = "Chat"
                }
                
                UserTabItem(
                    item: .profile,
                    image: "account",
                    title: "Profile"
                )
                .onTapGesture {
                    vm.selectedTab = .profile
                    vm.selectedTabString = "Profile"
                }
            }
            .padding(.vertical, 15)
            .offset(CGSize(width: 0.0, height: -5.0))
        }
    }
}

private struct UserTabItem: View {
    @EnvironmentObject private var vm: UserTabsVM
    @State var item: UserTabType
    var image: String
    var title: String

    var body: some View {
        VStack {
            Image(image)
                .renderingMode(.template)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 20, height: 20)
                .frame(maxWidth: .infinity)
            
            Text(title)
        } //: VStack
        .font(.lexendDeca(vm.selectedTab == item ? .semiBold : .light, size: 12))
        .foregroundColor(vm.selectedTab == item ? .primary1Color : .secondaryColor)
    }
}

#Preview {
    VStack {
        UserTabsView(vm: UserTabsVM(selectedTab: .home))
    }
        .frame(width: UIScreen.main.bounds.width, height: 50)
}
