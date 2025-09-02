//
//  PostListResponse.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//


import Foundation

// MARK: - Posts Response
struct PostsResponse: Codable {
    let posts: [Post]
    let total: Int
    let skip: Int
    let limit: Int
}

// MARK: - Post
struct Post: Codable, Identifiable {
    let id: Int
    let title: String
    let body: String
    let tags: [String]
    let reactions: Reactions?
    let views: Int?
    let userId: Int?
}

// MARK: - Reactions
struct Reactions: Codable {
    let likes: Int
    let dislikes: Int?
}

// MARK: - Users Response
struct UsersResponse: Codable {
    let users: [User]
    let total: Int
    let skip: Int
    let limit: Int
}

// MARK: - User
struct User: Codable, Identifiable {
    let id: Int
    let firstName: String
    let lastName: String
    let username: String
    let email: String
}
