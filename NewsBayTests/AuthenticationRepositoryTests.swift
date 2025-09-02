//
//  AuthenticationRepositoryTests.swift
//  NewsBayTests
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import XCTest
import Alamofire
@testable import NewsBay

final class AuthenticationRepositoryTests: XCTestCase {
    // MARK: - Mocks
    final class MockNetworking: NetworkingClient {
        var nextLoginResponse: LoginResponse?
        var nextMeResponse: MeResponse?
        var nextRefreshResponse: RefreshResponse?
        var error: Error?
        
        func request<T>(
            _ endpoint: String,
            method: HTTPMethod,
            parameters: Parameters?,
            encoding: ParameterEncoding,
            headers: HTTPHeaders?
        ) async throws -> T where T : Decodable {
            if let error { throw error }
            switch T.self {
            case is LoginResponse.Type:
                return nextLoginResponse as! T
            case is MeResponse.Type:
                return nextMeResponse as! T
            case is RefreshResponse.Type:
                return nextRefreshResponse as! T
            default:
                fatalError("Unhandled type: \(T.self)")
            }
        }
    }
    
    @MainActor
    final class MockStorage: StorageClient {
        var savedLogin: LoginResponse?
        var savedMe: MeResponse?
        var savedRefresh: RefreshResponse?
        var logins: [LoginModelDataModel] = []
        var meUsers: [MeModelDataModel] = []
        var tokens: [RefreshTokenModelDataModel] = []
        
        func saveLoginData(login: LoginResponse) async {
            savedLogin = login
            logins.append(LoginModelDataModel(id: login.id, username: login.username, email: login.email, firstName: login.firstName, lastName: login.lastName, gender: login.gender, image: login.image, accessToken: login.accessToken, refreshToken: login.refreshToken))
        }
        func saveMeData(me: MeResponse) async {
            savedMe = me
            meUsers.append(MeModelDataModel(id: me.id, username: me.username, email: me.email, firstName: me.firstName, lastName: me.lastName, gender: me.gender, image: me.image))
        }
        func saveRefreshToken(refresh: RefreshResponse) async {
            savedRefresh = refresh
            tokens.append(RefreshTokenModelDataModel(accessToken: refresh.accessToken, refreshToken: refresh.refreshToken))
        }
        func getLoginData() async throws -> [LoginModelDataModel] { logins }
        func getLoggedUserData() async throws -> [MeModelDataModel] { meUsers }
        func getTokenData() throws -> [RefreshTokenModelDataModel] { tokens }
        func clearAllData() async { logins.removeAll(); meUsers.removeAll(); tokens.removeAll() }
    }
    
    // MARK: - Tests
    @MainActor
    func testSuccessfulLoginFlow_savesData_andFetchesProfile_andRefreshesToken() async {
        let networking = MockNetworking()
        let storage = MockStorage()
        
        networking.nextLoginResponse = LoginResponse(id: 1, username: "john", email: "john@doe.com", firstName: "John", lastName: "Doe", gender: nil, image: nil, accessToken: "access", refreshToken: "refresh")
        networking.nextMeResponse = MeResponse(id: 1, username: "john", email: "john@doe.com", firstName: "John", lastName: "Doe", gender: nil, image: nil)
        networking.nextRefreshResponse = RefreshResponse(accessToken: "access2", refreshToken: "refresh2")
        
        let vm = LoginVM(networkingClient: networking, storageClient: storage)
        vm.username = "emilys"
        vm.password = "emilyspass"
        
        let expectation = XCTestExpectation(description: "login completion")
        await vm.proceedLoginAPI { success, _ in
            XCTAssertTrue(success)
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 2)
        
        XCTAssertEqual(storage.logins.count, 1)
        XCTAssertEqual(storage.meUsers.count, 1)
        XCTAssertEqual(storage.tokens.count, 1)
        XCTAssertEqual(storage.tokens.last?.accessToken, "access2")
    }
    
    @MainActor
    func testFailedLogin_invalidCredentials_showsError_andNoSaves() async {
        let networking = MockNetworking()
        let storage = MockStorage()
        networking.error = AFWrapperError.requestFailed("Invalid credentials")
        
        let vm = LoginVM(networkingClient: networking, storageClient: storage)
        vm.username = "john"
        vm.password = "wrong"
        
        let expectation = XCTestExpectation(description: "login completion")
        await vm.proceedLoginAPI { success, _ in
            XCTAssertFalse(success)
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 2)
        
        XCTAssertTrue(storage.logins.isEmpty)
        XCTAssertTrue(storage.meUsers.isEmpty)
        XCTAssertTrue(storage.tokens.isEmpty)
    }
}
