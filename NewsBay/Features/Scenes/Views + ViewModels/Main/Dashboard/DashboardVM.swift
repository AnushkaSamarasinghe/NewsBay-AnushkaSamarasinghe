//
//  DashboardVM.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import Foundation
import SwiftData
import Alamofire
import Observation

@Observable
final class DashboardVM: BaseVM {
    
    var clickedViewAllFeaturedPosts: Bool = false
    var clickedViewAllRecentPosts: Bool = false
    
    // MARK: Published Properties
    var featuredPosts: [Post] = []
    var recentPosts: [Post] = []
    var users: [User] = []
    var loggedUser: MeModelDataModel?
    
    var isLoading: Bool = false
    var searchQuery: String = "" { didSet { debounceSearch() } }
    
    // MARK: Pagination Properties
    private var allPosts: [Post] = []
    private var currentPage: Int = 0
    private var totalPosts: Int = 0
    private var limit: Int
    private var searchDebounceDelay: Int
    private var isFetching = false
    private var _hasMorePosts = true
    
    // MARK: Search Properties
    private var searchTask: Task<Void, Never>?
    var isSearching = false

    init() {
        self.limit = API.paginationLimit
        self.searchDebounceDelay = API.searchDebounceDelay
        super.init()
        Task { await loadInitialData() }
    }
}


extension DashboardVM {
    // MARK: Initial Data Loading
    @MainActor
    private func loadInitialData() async {
        loggedUser =  try? await storageClient.getLoggedUserData().last
        
        await fetchAllUsers()
        await fetchFeaturedPosts()
        await fetchAllRecentPosts()
        
        applyPagination()
    }
    
    // MARK: Fetch All Users
    private func fetchAllUsers() async {
        guard !isFetching else { return }
        isFetching = true
        
        do {
            let endpoint = Constant.users + "?limit=0"
            
            let response: UsersResponse = try await networkingClient.request(
                endpoint
            )
            self.users = response.users
        } catch {
            showErrorLogger(message: "fetch all users failed: \(error.localizedDescription)")
        }
        
        isFetching = false
    }
    
    // MARK: Featured Posts
    private func fetchFeaturedPosts() async {
        do {
            let endpoint = Constant.posts + "?limit=10&skip=0"
            
            let response: PostsResponse = try await networkingClient.request(
                endpoint
            )
            self.featuredPosts = response.posts
        } catch {
            showErrorLogger(message: "fetch featured posts failed: \(error.localizedDescription)")
        }
    }
    
    // MARK: Recent Posts (Fetch All)
    private func fetchAllRecentPosts() async {
        guard !isFetching else { return }
        isFetching = true
        
        do {
            let endpoint = Constant.posts + "?limit=\(currentPage * limit)&skip=0"
            
            let response: PostsResponse = try await networkingClient.request(
                endpoint
            )
            self.allPosts = response.posts
            self.totalPosts = response.total
            self._hasMorePosts = response.posts.count < response.total
        } catch {
            showErrorLogger(message: "fetch all posts failed: \(error.localizedDescription)")
        }
        
        isFetching = false
    }
    
    // MARK: Pagination
    private func applyPagination() {
        let startIndex = currentPage * limit
        let endIndex = min(startIndex + limit, allPosts.count)
        
        if startIndex < allPosts.count {
            let newPosts = Array(allPosts[startIndex..<endIndex])
            if currentPage == 0 {
                recentPosts = newPosts
            } else {
                recentPosts.append(contentsOf: newPosts)
            }
            _hasMorePosts = endIndex < allPosts.count
            showInfoLogger(message: "Total Displayed: \(recentPosts.count) \nHas More Posts: \(_hasMorePosts)")
        } else {
            _hasMorePosts = false
            showErrorLogger(message: "No more posts to load")
        }
    }
    
    // MARK: Load More Posts
    func loadMorePosts() async {
        guard !isLoading && _hasMorePosts && !isSearching else {
            showErrorLogger(message: "Load More Posts Blocked")
            return
        }
        
        showSuccessLogger(message: "Load More Posts...")
        isLoading = true
        startLoading()
        
        try? await Task.sleep(for: .seconds(3))
        
        currentPage += 1
        applyPagination()
        
        isLoading = false
        stopLoading()
        showSuccessLogger(message: "Load More Posts Completed..")
    }
    
    // MARK: Search Implementation
    func debounceSearch() {
        searchTask?.cancel()
        
        searchTask = Task { [weak self] in
            try? await Task.sleep(for: .nanoseconds(self?.searchDebounceDelay ?? 0))
            
            guard !Task.isCancelled, let self else { return }
            await self.performSearch(query: self.searchQuery)
        }
    }
    
    private func performSearch(query: String) async {
        guard !query.isEmpty else {
            isSearching = false
            currentPage = 0
            applyPagination()
            return
        }
        
        isSearching = true
        isLoading = true
        
        do {
            let endpoint = Constant.searchPosts + "?q=\(query)&limit=0&skip=0"
            
            let response: PostsResponse = try await networkingClient.request(
                endpoint
            )
            self.recentPosts = response.posts
            self._hasMorePosts = false
        } catch {
            showErrorLogger(message: "search failed: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
    
    // MARK: Refresh Data
    func refreshData() async {
        currentPage = 0
        allPosts.removeAll()
        recentPosts.removeAll()
        _hasMorePosts = true
        isSearching = false
        
        await loadInitialData()
    }
    
    // MARK: Public Methods
    var canLoadMore: Bool {
        return _hasMorePosts && !isSearching && !isLoading
    }
}

extension DashboardVM {
    func initialLoading() async {
        if featuredPosts.isEmpty && recentPosts.isEmpty {
            startLoading()
            try? await Task.sleep(for: .seconds(1))
            stopLoading()
        }
    }
}
