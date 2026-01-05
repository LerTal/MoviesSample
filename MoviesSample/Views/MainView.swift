//
//  MainView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine

struct MainView: View {
    @StateObject private var homeViewModel = HomeViewModelImpl()
    @StateObject private var upcomingViewModel = UpcomingViewModelImpl()
    @StateObject private var searchViewModel = SearchViewModelImpl()
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                HomeView(viewModel: homeViewModel)
            }
            Tab("Upcoming", systemImage: "play.circle") {
                UpcomingView(viewModel: upcomingViewModel)
            }
            Tab("Search", systemImage: "magnifyingglass") {
                SearchView(viewModel: searchViewModel)
            }
            Tab("Downloads", systemImage: "arrow.down.circle") {
                DownloadsView()
            }
        }
    }
}

#Preview {
    MainView()
}
