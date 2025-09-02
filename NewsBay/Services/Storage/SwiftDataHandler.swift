//
//  SwiftDataHandler.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import Foundation
import SwiftUI
import SwiftData


struct SwiftDataHelper {
    static var dataModels: [any PersistentModel.Type] = [
        // Core
        LoginModelDataModel.self,
        MeModelDataModel.self,
        RefreshTokenModelDataModel.self
    ]
    
    static var modelContainer = try! ModelContainer(for:
                                                        // Core
                                                        LoginModelDataModel.self,
                                                        MeModelDataModel.self,
                                                        RefreshTokenModelDataModel.self
    )
}

import SwiftUI
import SwiftData

struct SwiftDataHandler {
    static var shared = SwiftDataHandler()
    @Environment(\.modelContext) private var modelContext
    let modelContainer = SwiftDataHelper.modelContainer
    
    // MARK: - Save Login Data
    @MainActor
    func saveLoginData(login: LoginResponse) async {
        let newObj = LoginModelDataModel(id: login.id,
                                         username: login.username,
                                         email: login.email,
                                         firstName: login.firstName,
                                         lastName: login.lastName,
                                         gender: login.gender,
                                         image: login.image,
                                         accessToken: login.accessToken,
                                         refreshToken: login.refreshToken
        )
        
        print("====> Login Object Saved")
        modelContainer.mainContext.insert(newObj)
        
        do {
            try modelContainer.mainContext.save()
            modelContainer.mainContext.autosaveEnabled = true
            print("\n🔋 =====> Login Object Saved : \(newObj) <===== 🔋\n")
        } catch {
            print("❌ Failed to save Login Object: \(error)")
        }
    }
    
    // MARK: - Save Me Data
    @MainActor
    func saveMeData(me: MeResponse) async {
        let newObj = MeModelDataModel(id: me.id,
                                      username: me.username,
                                      email: me.email,
                                      firstName: me.firstName,
                                      lastName: me.lastName,
                                      gender: me.gender,
                                      image: me.image
        )
        
        print("====> User (Me) Object Saved")
        modelContainer.mainContext.insert(newObj)
        
        do {
            try modelContainer.mainContext.save()
            modelContainer.mainContext.autosaveEnabled = true
            print("\n🔋 =====> User (Me) Object Saved : \(newObj) <===== 🔋\n")
        } catch {
            print("❌ Failed to save Me Object: \(error)")
        }
    }
    
    // MARK: - Save Refresh Token
    @MainActor
    func saveRefreshToken(refresh: RefreshResponse) async {
        let newObj = RefreshTokenModelDataModel(accessToken: refresh.accessToken,
                                                refreshToken: refresh.refreshToken
        )
        
        print("====> Refresh Token Saved")
        modelContainer.mainContext.insert(newObj)
        
        do {
            try modelContainer.mainContext.save()
            modelContainer.mainContext.autosaveEnabled = true
            print("\n🔋 =====> Refresh Token Saved : \(newObj) <===== 🔋\n")
        } catch {
            print("❌ Failed to save Refresh Token: \(error)")
        }
    }
    
    // MARK: - Fetch Functions
    @MainActor
    func getLoginData() async throws -> [LoginModelDataModel] {
        try modelContainer.mainContext.fetch(FetchDescriptor<LoginModelDataModel>())
    }
    
    @MainActor
    func getLoggedUserData() async throws -> [MeModelDataModel] {
        try modelContainer.mainContext.fetch(FetchDescriptor<MeModelDataModel>())
    }
    
    @MainActor
    func getTokenData() throws -> [RefreshTokenModelDataModel] {
        try modelContainer.mainContext.fetch(FetchDescriptor<RefreshTokenModelDataModel>())
    }
    
    // MARK: - Clear Database (Delete All Local Data)
    @MainActor
    func clearAllData() async {
        let context = modelContainer.mainContext
        
        do {
            // Delete all LoginModelData
            let logins = try context.fetch(FetchDescriptor<LoginModelDataModel>())
            logins.forEach { context.delete($0) }
            
            // Delete all MeModelData
            let users = try context.fetch(FetchDescriptor<MeModelDataModel>())
            users.forEach { context.delete($0) }
            
            // Delete all RefreshTokenModelData
            let tokens = try context.fetch(FetchDescriptor<RefreshTokenModelDataModel>())
            tokens.forEach { context.delete($0) }
            
            // Save after deletion
            try context.save()
            print("🗑️ Cleared all local SwiftData models successfully.")
        } catch {
            print("❌ Failed to clear SwiftData database: \(error)")
        }
    }
}

