////
////  MainView.swift
////  MoviesSample
////
////  Created by Tal L on 04/01/2026.
////
//
//import SwiftUI
//internal import Combine
//
//struct MainView: View {
//    @StateObject private var coordinator = AppCoordinator()
//    
//    var body: some View {
//        TabView {
//            Tab("Home", systemImage: "house") {
//                HomeView(viewModel: HomeViewModelImpl())
//            }
//            Tab("Upcoming", systemImage: "play.circle") {
//                UpcomingView(viewModel: UpcomingViewModelImpl())
//            }
//            Tab("Search", systemImage: "magnifyingglass") {
//                SearchView(viewModel: SearchViewModelImpl())
//            }
//            Tab("Downloads", systemImage: "arrow.down.circle") {
//                DownloadsView()
//            }
//        }
//    }
//}
//
//#Preview {
//    MainView()
//}
