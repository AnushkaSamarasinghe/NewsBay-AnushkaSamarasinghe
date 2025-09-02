//
//  SwiftDataHandlerTests.swift
//  NewsBayTests
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import XCTest
@testable import NewsBay

final class SwiftDataHandlerTests: XCTestCase {
    @MainActor
    func testSaveFetchClearFlow() async throws {
        let storage: StorageClient = SwiftDataHandler.shared
        await storage.clearAllData()
        
        await storage.saveLoginData(login: .init(id: 10, username: "u", email: "e@e.com", firstName: "f", lastName: "l", gender: nil, image: nil, accessToken: "a", refreshToken: "r"))
        await storage.saveMeData(me: .init(id: 10, username: "u", email: "e@e.com", firstName: "f", lastName: "l", gender: nil, image: nil))
        await storage.saveRefreshToken(refresh: .init(accessToken: "a2", refreshToken: "r2"))
        
        let logins = try await storage.getLoginData()
        let me = try await storage.getLoggedUserData()
        let tokens = try storage.getTokenData()
        
        XCTAssertEqual(logins.count, 1)
        XCTAssertEqual(me.count, 1)
        XCTAssertEqual(tokens.count, 1)
        
        await storage.clearAllData()
        let loginsAfterClear = try await storage.getLoginData()
        let meAfterClear = try await storage.getLoggedUserData()
        let tokensAfterClear = try storage.getTokenData()
        
        XCTAssertTrue(loginsAfterClear.isEmpty)
        XCTAssertTrue(meAfterClear.isEmpty)
        XCTAssertTrue(tokensAfterClear.isEmpty)
    }
}


