//
//  NavigationRouter.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import Foundation
import SwiftUI
import SwiftData


public enum Destination: String {
    case login
    case signup
    case userTabs
    case dashboard
    case profile
}


/// View Factory
@MainActor
final class ViewFactory {
    static let shared = ViewFactory()
    
    init(){}
    
    func setViewForDestination(_ destination: Destination, _ data: Any? = nil) -> AnyView {
        switch destination {
        case .login:
            return AnyView(LoginView())
        case .signup:
            return AnyView(SignUpView())
        case .userTabs:
            return AnyView(UserTabsView(vm: UserTabsVM.init(selectedTab: .home)))
        case .dashboard:
            return AnyView(DashboardView())
        case .profile:
            return AnyView(ProfileView())
        }
    }
}

/// Root View
extension ViewFactory {
    func isAuthenticated() -> Bool {
        if let tokenData = try? SwiftDataHandler.shared.getTokenData(), !tokenData.isEmpty {
            return true
        } else {
            return false
        }
    }
    
    func setRootView() -> AnyView {
        if isAuthenticated() {
            return self.setViewForDestination(.userTabs)
        } else {
            return self.setViewForDestination(.login)
        }
    }
}


/// Navigation Router
final class Router: ObservableObject {
    @Published var navigationPath = NavigationPath()
    private var data: Any?

    func navigate(to destination: Destination, _ data: Any? = nil) {
        self.data = data
        navigationPath.append(destination)
    }
    
    func navigateBack() {
        navigationPath.removeLast()
    }
    
    func navigateToRoot() {
        navigationPath.removeLast(navigationPath.count)
    }
    
    func getData() -> Any?{
        return data
    }
}
