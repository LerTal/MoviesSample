//
//  MainView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                HomeView()
            }
            Tab("Upcoming", systemImage: "play.circle") {
                UpcomingView()
            }
            Tab("Search", systemImage: "magnifyingglass") {
                SearchView()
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
