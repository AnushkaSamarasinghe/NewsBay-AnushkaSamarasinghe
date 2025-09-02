//
//  NetworkingClient.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation
import Alamofire

protocol NetworkingClient {
    func request<T: Decodable>(
        _ endpoint: String,
        method: HTTPMethod,
        parameters: Parameters?,
        encoding: ParameterEncoding,
        headers: HTTPHeaders?
    ) async throws -> T
}

extension AFWrapper: NetworkingClient {}

extension NetworkingClient {
    // GET with no params/headers
    func request<T: Decodable>(_ endpoint: String) async throws -> T {
        try await request(
            endpoint,
            method: .get,
            parameters: nil,
            encoding: JSONEncoding.default,
            headers: nil
        )
    }

    // With explicit method only
    func request<T: Decodable>(_ endpoint: String, method: HTTPMethod) async throws -> T {
        try await request(
            endpoint,
            method: method,
            parameters: nil,
            encoding: JSONEncoding.default,
            headers: nil
        )
    }

    // With method and parameters (common for POST)
    func request<T: Decodable>(_ endpoint: String, method: HTTPMethod, parameters: Parameters?) async throws -> T {
        try await request(
            endpoint,
            method: method,
            parameters: parameters,
            encoding: JSONEncoding.default,
            headers: nil
        )
    }

    // With method and headers (common for GET with Bearer token)
    func request<T: Decodable>(_ endpoint: String, method: HTTPMethod, headers: HTTPHeaders?) async throws -> T {
        try await request(
            endpoint,
            method: method,
            parameters: nil,
            encoding: JSONEncoding.default,
            headers: headers
        )
    }
}


