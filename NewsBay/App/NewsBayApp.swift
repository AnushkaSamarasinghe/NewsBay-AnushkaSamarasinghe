//
//  NewsBayApp.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//


import SwiftUI
import SwiftData

@main
struct CredeSaasApps: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema(SwiftDataHelper.dataModels)
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("⚠️⚠️⚠️ ===> Could not create ModelContainer: \n\(error) \n<=== ⚠️⚠️⚠️")
        }
    }()
    
    @ObservedObject var router = Router()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.navigationPath) {
                ViewFactory.shared.setRootView()
                    .navigationDestination(for: Destination.self) { destination in
                        ViewFactory.shared.setViewForDestination(destination, router.getData())
                    }
            }
            .onAppear {
                ASP.shared.configure()
            }
        }
        .modelContainer(sharedModelContainer)
        .environmentObject(router)
    }
}
