//
//  StorageClient.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation

protocol StorageClient {
    @MainActor func saveLoginData(login: LoginResponse) async
    @MainActor func saveMeData(me: MeResponse) async
    @MainActor func saveRefreshToken(refresh: RefreshResponse) async
    @MainActor func getLoginData() async throws -> [LoginModelDataModel]
    @MainActor func getLoggedUserData() async throws -> [MeModelDataModel]
    @MainActor func getTokenData() throws -> [RefreshTokenModelDataModel]
    @MainActor func clearAllData() async
}

extension SwiftDataHandler: StorageClient {}
