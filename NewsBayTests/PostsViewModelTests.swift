//
//  PostsViewModelTests.swift
//  NewsBayTests
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import XCTest
import Alamofire
@testable import NewsBay

final class PostsViewModelTests: XCTestCase {
    final class MockNetworking: NetworkingClient {
        var postsResponse: PostsResponse?
        var usersResponse: UsersResponse?
        var error: Error?
        
        func request<T>(_ endpoint: String, method: HTTPMethod, parameters: Parameters?, encoding: ParameterEncoding, headers: HTTPHeaders?) async throws -> T where T : Decodable {
            if let error { throw error }
            switch T.self {
            case is PostsResponse.Type:
                return postsResponse as! T
            case is UsersResponse.Type:
                return usersResponse as! T
            default: fatalError("Unhandled type: \(T.self)")
            }
        }
    }
    
    @MainActor
    func testFetchInitialData_populatesFeaturedAndRecent() async {
        let net = MockNetworking()
        net.usersResponse = UsersResponse(users: [User(id: 1, firstName: "Jane", lastName: "Doe", username: "jane", email: "jane@doe.com")], total: 1, skip: 0, limit: 0)
        let samplePosts = (1...20).map { i in
            Post(id: i, title: "Post \(i)", body: "Body \(i)", tags: [], reactions: Reactions(likes: i, dislikes: nil), views: nil, userId: 1)
        }
        net.postsResponse = PostsResponse(posts: samplePosts, total: 40, skip: 0, limit: 20)
        
        let vm = DashboardVM()
        vm.networkingClient = net
        vm.storageClient = SwiftDataHandler.shared
        
        try? await Task.sleep(for: .milliseconds(50))
        
        XCTAssertFalse(vm.featuredPosts.isEmpty)
        
        XCTAssertFalse(vm.recentPosts.isEmpty)
    }
    
    @MainActor
    func testSearch_replacesRecent_andStopsPagination() async {
        let net = MockNetworking()
        net.usersResponse = UsersResponse(users: [], total: 0, skip: 0, limit: 0)
        net.postsResponse = PostsResponse(posts: [Post(id: 99, title: "Query Hit", body: "Found", tags: [], reactions: Reactions(likes: 1, dislikes: nil), views: nil, userId: nil)], total: 1, skip: 0, limit: 1)
        
        let vm = DashboardVM()
        vm.networkingClient = net
        vm.storageClient = SwiftDataHandler.shared
        vm.searchQuery = "abc"
        vm.debounceSearch()
        try? await Task.sleep(for: .milliseconds(10))
        await vm.refreshData()
        
        vm.searchQuery = "abc"
        vm.debounceSearch()
        try? await Task.sleep(for: .milliseconds(10))
        
        XCTAssertEqual(vm.recentPosts.first?.id, 99)
        XCTAssertFalse(vm.canLoadMore)
    }
    
    @MainActor
    func testLoadMore_increasesRecentPosts() async {
        let net = MockNetworking()
        let initial = (1...40).map { i in
            Post(id: i, title: "Post \(i)", body: "Body \(i)", tags: [], reactions: Reactions(likes: i, dislikes: nil), views: nil, userId: 1)
        }
        net.usersResponse = UsersResponse(users: [], total: 0, skip: 0, limit: 0)
        net.postsResponse = PostsResponse(posts: initial, total: 80, skip: 0, limit: 40)
        
        let vm = DashboardVM()
        vm.networkingClient = net
        vm.storageClient = SwiftDataHandler.shared
        try? await Task.sleep(for: .milliseconds(50))
        
        let originalCount = vm.recentPosts.count
        await vm.loadMorePosts()
        XCTAssertGreaterThan(vm.recentPosts.count, originalCount)
    }
    
    @MainActor
    func testErrorHandling_onFetch_setsNoCrash() async {
        let net = MockNetworking()
        net.error = AFWrapperError.requestFailed("boom")
        
        let vm = DashboardVM()
        vm.networkingClient = net
        vm.storageClient = SwiftDataHandler.shared
        try? await Task.sleep(for: .milliseconds(50))
        
        XCTAssertTrue(vm.featuredPosts.isEmpty)
        XCTAssertTrue(vm.recentPosts.isEmpty)
    }
}


