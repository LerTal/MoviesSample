//
//  HomeView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine

class MockHomeViewCoordinator: HomeViewCoordinator {
    func didSelectTitle(_ title: Title) {
        print("Selected title: \(title.title)")
    }
}

protocol HomeViewCoordinator: AnyObject {
    func didSelectTitle(_ title: Title)
}

class MockHomeViewModel: HomeViewModel {
    @Published var trendingMoviesTitle: String = "Trending Movies"
    @Published var trendingTVShowsTitle: String = "Trending TV Shows"
    @Published var topRatedMoviesTitle: String = "Top Rated Movies"
    @Published var topRatedTVShowsTitle: String = "Top Rated TV Shows"
    
    @Published var trendingMovies: [Title] = []
    @Published var trendingTVShows: [Title] = []
    @Published var topRatedMovies: [Title] = []
    @Published var topRatedTVShows: [Title] = []
    
    private let coordinator: HomeViewCoordinator
    
    init(coordinator: HomeViewCoordinator = MockHomeViewCoordinator()) {
        self.coordinator = coordinator
        fetchData()
    }
    
    func fetchData() {
        trendingMovies = Title.samples
        trendingTVShows = Title.samples
        topRatedMovies = Title.samples
        topRatedTVShows = Title.samples
    }
    
    func didSelectTrendingMovie(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didSelectTrendingTVShows(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didSelectTopRatedMovies(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didSelectTopRatedTVShows(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
}

@MainActor
class HomeViewModelImpl: HomeViewModel {
    @Published var trendingMoviesTitle: String = "Trending Movies"
    @Published var trendingTVShowsTitle: String = "Trending TV Shows"
    @Published var topRatedMoviesTitle: String = "Top Rated Movies"
    @Published var topRatedTVShowsTitle: String = "Top Rated TV Shows"
    
    @Published var trendingMovies: [Title] = []
    @Published var trendingTVShows: [Title] = []
    @Published var topRatedMovies: [Title] = []
    @Published var topRatedTVShows: [Title] = []
    
    private let coordinator: HomeViewCoordinator
    private let titlesService: TitlesService
    
    init(coordinator: HomeViewCoordinator, titlesService: TitlesService) {
        self.coordinator = coordinator
        self.titlesService = titlesService
        Task {
            await fetchData()
        }
    }
    
    func fetchData() async {
        async let trendingMoviesTask = titlesService.getTrendingTitles(type: .movie)
        async let trendingTVShowsTask = titlesService.getTrendingTitles(type: .tv)
        async let topRatedMoviesTask = titlesService.getTopRatedTitles(type: .movie)
        async let topRatedTVShowsTask = titlesService.getTopRatedTitles(type: .tv)
        
        trendingMovies = (try? await trendingMoviesTask) ?? []
        trendingTVShows = (try? await trendingTVShowsTask) ?? []
        topRatedMovies = (try? await topRatedMoviesTask) ?? []
        topRatedTVShows = (try? await topRatedTVShowsTask) ?? []
    }
    
    func didSelectTrendingMovie(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didSelectTrendingTVShows(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didSelectTopRatedMovies(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didSelectTopRatedTVShows(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
}

protocol HomeViewModel: ObservableObject {
    var trendingMoviesTitle: String { get }
    var trendingTVShowsTitle: String { get }
    var topRatedMoviesTitle: String { get }
    var topRatedTVShowsTitle: String { get }
    
    var trendingMovies: [Title] { get }
    var trendingTVShows: [Title] { get }
    var topRatedMovies: [Title] { get }
    var topRatedTVShows: [Title] { get }
    
    func didSelectTrendingMovie(_ title: Title)
    func didSelectTrendingTVShows(_ title: Title)
    func didSelectTopRatedMovies(_ title: Title)
    func didSelectTopRatedTVShows(_ title: Title)
}

struct HomeView<ViewModel: HomeViewModel>: View {
    private let sectionSpacing: CGFloat = 25
    @StateObject var viewModel: ViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: sectionSpacing) {
                HorizontalListView(
                    title: viewModel.trendingMoviesTitle,
                    titles: viewModel.trendingMovies,
                    onSelect: viewModel.didSelectTrendingMovie
                )
                
                HorizontalListView(
                    title: viewModel.trendingTVShowsTitle,
                    titles: viewModel.trendingTVShows,
                    onSelect: viewModel.didSelectTrendingTVShows
                )
                
                HorizontalListView(
                    title: viewModel.topRatedMoviesTitle,
                    titles: viewModel.topRatedMovies,
                    onSelect: viewModel.didSelectTopRatedMovies
                )
                
                HorizontalListView(
                    title: viewModel.topRatedTVShowsTitle,
                    titles: viewModel.topRatedTVShows,
                    onSelect: viewModel.didSelectTopRatedTVShows
                )
            }
            .padding(.horizontal, 5)
            .padding(.top, sectionSpacing)
        }
    }
}

struct HorizontalListView: View {
    let title: String
    let titles: [Title]
    let onSelect: (Title) -> Void
    
    init(title: String, titles: [Title], onSelect: @escaping (Title) -> Void) {
        self.title = title
        self.titles = titles
        self.onSelect = onSelect
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.title2)
                .bold()
            
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(titles) { titleItem in
                        ZStack {
                            AsyncImage(url: URL(string: titleItem.posterPath ?? "")) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFill()
                                default:
                                    Image(systemName: "photo")
                                        .resizable()
                                        .scaledToFit()
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                        .frame(width: 100, height: 120)
                        .clipShape(.rect(cornerRadius: 12))
                        .overlay(content: {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(.black, style: StrokeStyle(lineWidth: 1))
                        })
                        .onTapGesture {
                            onSelect(titleItem)
                        }
                    }
                }
            }
            .frame(height: 120)
        }
    }
}

#Preview {
    HomeView(viewModel: MockHomeViewModel())
}
