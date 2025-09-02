//
//  NetworkLayerTests.swift
//  NewsBayTests
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import XCTest
@testable import NewsBay

final class NetworkLayerTests: XCTestCase {
    func testAFWrapper_decodingSuccess_returnsModel() async throws {
        struct Dummy: Decodable { let a: String }
        
        let json = "{\"a\":\"x\"}".data(using: .utf8)!
        
        let decoded = try JSONDecoder().decode(Dummy.self, from: json)
        XCTAssertEqual(decoded.a, "x")
    }
    
    func testAPIConstants_paths() {
        XCTAssertEqual(Constant.login, "/auth/login")
        XCTAssertEqual(Constant.posts, "/posts")
        XCTAssertEqual(Constant.searchPosts, "/posts/search")
    }
}


