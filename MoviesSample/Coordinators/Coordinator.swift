//
//  Coordinator.swift
//  MoviesSample
//
//  Created by Tal L on 05/01/2026.
//

import Foundation
import SwiftUI
internal import Combine

enum Route: Hashable, Identifiable {
    case titleDetails(title: Title)
    
    var id: String {
        switch self {
        case .titleDetails(let title): return "title_\(title.id)"
        }
    }
}

enum Tab: String, CaseIterable {
    case home
    case upcoming
    case search
    case downloads
    
    var title: String { rawValue.capitalized }
    var icon: String {
        switch self {
        case .home: return "house"
        case .upcoming: return "play.circle"
        case .search: return "magnifyingglass"
        case .downloads: return "arrow.down.circle"
        }
    }
}

class AppCoordinator: ObservableObject {
    @Published var selectedTab: Tab = .home
    
    lazy var homeCoordinator = TabCoordinator(appCoordinator: self)
    lazy var upcomingCoordinator = TabCoordinator(appCoordinator: self)
    lazy var searchCoordinator = TabCoordinator(appCoordinator: self)
    lazy var downloadsCoordinator = TabCoordinator(appCoordinator: self)
    
    func coordinator(for tab: Tab) -> TabCoordinator {
        switch tab {
        case .home: return homeCoordinator
        case .upcoming: return upcomingCoordinator
        case .search: return searchCoordinator
        case .downloads: return downloadsCoordinator
        }
    }
}

class TabCoordinator: ObservableObject, HomeViewCoordinator, UpcomingViewCoordinator, SearchViewCoordinator, DwonloadsViewCoordinator {
    @Published var path = NavigationPath()
    @Published var sheet: Route?
    
    private let appCoordinator: AppCoordinator
    init(appCoordinator: AppCoordinator) {
        self.appCoordinator = appCoordinator
    }
    
    private func push(_ route: Route) throws {
        path.append(route)
    }
    
    private func pop() throws {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    private func present(_ route: Route) {
        self.sheet = route
    }
    
    private func switchToTab(_ tab: Tab) {
        appCoordinator.selectedTab = tab
    }
    
    // HomeCoordinator & UpcomingViewCoordinator & SearchViewCoordinator & DwonloadsViewCoordinator
    func didSelectTitle(_ title: Title) {
        try? push(.titleDetails(title: title))
    }
    
    func didSaveTitle(_ title: Title) {
        try? pop()
    }
}

struct CoordinatorView: View {
    @StateObject var appCoordinator: AppCoordinator
    let titlesService = TitlesServiceImpl()
    
    var body: some View {
        TabView(selection: $appCoordinator.selectedTab) {
            ForEach(Tab.allCases, id: \.self) { tab in
                TabWrapperView(
                    tab: tab,
                    tabCoordinator: appCoordinator.coordinator(for: tab),
                    titlesService: titlesService
                )
                .tabItem {
                    Label(tab.title, systemImage: tab.icon)
                }
                .tag(tab)
            }
        }
    }
}

struct TabWrapperView: View {
    let tab: Tab
    @ObservedObject var tabCoordinator: TabCoordinator
    let titlesService: TitlesService
    
    var body: some View {
        NavigationStack(path: $tabCoordinator.path) {
            Group {
                switch tab {
                case .home:
                    let homeViewModel = HomeViewModelImpl(
                        coordinator: tabCoordinator,
                        titlesService: titlesService
                    )
                    HomeView(viewModel: homeViewModel)
                case .search:
                    let searchViewModel = SearchViewModelImpl(
                        coordinator: tabCoordinator,
                        titlesService: titlesService
                    )
                    SearchView(viewModel: searchViewModel)
                case .upcoming:
                    let upcomingViewModel = UpcomingViewModelImpl(
                        coordinator: tabCoordinator,
                        titlesService: titlesService
                    )
                    UpcomingView(viewModel: upcomingViewModel)
                case .downloads:
                    let downloadsViewModel = DownloadsViewModelImpl(
                        coordinator: tabCoordinator
                    )
                    DownloadsView(viewModel: downloadsViewModel)
                }
            }
            .navigationDestination(for: Route.self) { route in
                destinationFactory(route: route)
            }
        }
        .sheet(item: $tabCoordinator.sheet, content: destinationFactory)
    }
    
    @ViewBuilder
    func destinationFactory(route: Route) -> some View {
        switch route {
        case .titleDetails(let title):
            let titleDetailViewModel = TitleDetailViewModelImpl(
                title: title,
                coordinator: tabCoordinator
            )
            TitleDetailView(viewModel: titleDetailViewModel)
        }
    }
}
