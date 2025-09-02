//
//  DashboardView.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-31.
//

import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var router: Router
    @Bindable var vm = DashboardVM()
    
    var body: some View {
        VStack {
            HStack {
                Text("Good Morning!")
                    .font(.lexendDeca(.bold, size: 22))
                    .foregroundStyle(Color.onSurfaceColor)
                
                Spacer()
                
                ProfileIcon(firstName: vm.loggedUser?.firstName ?? "",
                            lastName: vm.loggedUser?.lastName ?? "",
                            fontSize: 14,
                            backgroundColor: .primary1Color,
                            fontColor: .whiteColor,
                            width: 40,
                            height: 40
                )
            }//: HStack
            .padding(.horizontal, 20)
            
            SearchField(query: $vm.searchQuery)
                .onChange(of: vm.searchQuery) { oldValue, newValue in
                    vm.debounceSearch()
                }
                .padding(.horizontal, 20)
            
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 20) {
                    if !vm.clickedViewAllRecentPosts {
                        if !vm.isSearching {
                            //MARK: Featured Posts
                            VStack {
                                HStack {
                                    Text("Featured Posts")
                                        .font(.lexendDeca(.medium, size: 18))
                                        .foregroundStyle(Color.onSurfaceColor)
                                    
                                    Spacer()
                                    
                                    // View All Button Action
                                    Button {
                                        vm.clickedViewAllFeaturedPosts.toggle()
                                    } label: {
                                        Text(!vm.clickedViewAllFeaturedPosts ? "View All" : "Minimize")
                                            .font(.lexendDeca(.regular, size: 14))
                                            .foregroundStyle(Color.successColor)
                                    }//: Button
                                }//: HStack
                                .padding(.horizontal, 20)
                                .opacity(!vm.featuredPosts.isEmpty ? 1 : 0)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack {
                                        ForEach(vm.featuredPosts.prefix(5)) { post in
                                            FeaturedPostCard(
                                                cardTitle: post.title,
                                                cardImage: "",
                                                author: vm.users.first(where: { $0.id == post.userId }),
                                                reactionsCount: "\(post.reactions?.likes ?? 0)"
                                            )
                                        }//: ForEach
                                    }//: HStack
                                    .padding([.bottom, .horizontal], 20)
                                }//: ScrollView
                                .padding(.top, 5)
                                
                                if vm.clickedViewAllFeaturedPosts {
                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack {
                                            ForEach(vm.featuredPosts.suffix(5)) { post in
                                                FeaturedPostCard(
                                                    cardTitle: post.title,
                                                    cardImage: "",
                                                    author: vm.users.first(where: { $0.id == post.userId }),
                                                    reactionsCount: "\(post.reactions?.likes ?? 0)"
                                                )
                                            }//: ForEach
                                        }//: HStack
                                        .padding([.bottom, .horizontal], 20)
                                    }//: ScrollView
                                }
                            }//: VStack
                        }
                    }
                    
                    if !vm.clickedViewAllFeaturedPosts {
                        //MARK: Recent Posts
                        VStack {
                            HStack {
                                Text("Recent Posts")
                                    .font(.lexendDeca(.medium, size: 18))
                                    .foregroundStyle(Color.onSurfaceColor)
                                
                                Spacer()
                                
                                // View All Button Action
                                Button {
                                    vm.clickedViewAllRecentPosts.toggle()
                                } label: {
                                    Text(!vm.clickedViewAllRecentPosts ? "View All" : "Minimize")
                                        .font(.lexendDeca(.regular, size: 14))
                                        .foregroundStyle(Color.successColor)
                                }//: Button
                            }//: HStack
                            .padding(.horizontal, 20)
                            .opacity(!vm.recentPosts.isEmpty ? 1 : 0)
                            
                            LazyVStack(spacing: 16) {
                                ForEach(Array(vm.recentPosts.enumerated()), id: \.element.id) { index, post in
                                    RecentPostCard(
                                        cardTitle: post.title,
                                        cardDetail: post.body,
                                        author: vm.users.first(where: { $0.id == post.userId }),
                                        reactionsCount: "\(post.reactions?.likes ?? 0)",
                                        commentsCount: "\(Int.random(in: 1...50))",
                                        postAgoTimeCount: "\(Int.random(in: 1...23))h ago"
                                    )
                                    .onAppear {
                                        // Trigger pagination when come to the last item
                                        if index >= vm.recentPosts.count - 1 && vm.canLoadMore {
                                            Task { await vm.loadMorePosts() }
                                        }
                                    }
                                }//: ForEach
                            }//: LazyVStack
                            .padding(.horizontal, 16)
                            .padding(.top, 5)
                        }//: VStack
                    }
                }//: LazyVStack
            }//: ScrollView
            .refreshable {
                await vm.refreshData()
            }
            .task {
                await vm.initialLoading()
            }
            .padding(.top, 20)
            
        }//: VStack
        .withBaseViewMod()
    }
}


#Preview {
    DashboardView()
}
