//
//  SearchView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine

class MockSearchViewCoordinator: SearchViewCoordinator {
    func didSelectTitle(_ title: Title) {
        print("Selected title: \(title.title)")
    }
}

protocol SearchViewCoordinator: AnyObject {
    func didSelectTitle(_ title: Title)
}

class MockSearchViewModel: SearchViewModel {
    @Published var titles: [Title] = []
    @Published var searchText: String = ""
    @Published var screenTitle: String = "Movie Search"
    @Published var showMovies: Bool = true
    
    private let coordinator: SearchViewCoordinator
    
    init(coordinator: SearchViewCoordinator = MockSearchViewCoordinator()) {
        self.coordinator = coordinator
        fetchTitles()
    }
    
    func fetchTitles() {
        titles = Title.samples
    }
    
    func didSelectTitle(_ title: Title) {
        print("\(#function) - \(title.title)")
        titles = Title.samples.reversed()
    }
}

class SearchViewModelImpl: SearchViewModel {
    @Published var titles: [Title] = []
    @Published var searchText: String = ""
    @Published var screenTitle: String = "Movie Search"
    @Published var showMovies: Bool = true
    var type: MediaType = .movie
    
    private let coordinator: SearchViewCoordinator
    private let titlesService: TitlesService
    
    private var cancellables = Set<AnyCancellable>()
    
    init(coordinator: SearchViewCoordinator, titlesService: TitlesService) {
        self.coordinator = coordinator
        self.titlesService = titlesService
        binds()
        Task {
            await fetchTitles()
        }
    }
    
    func binds() {
        $searchText
            .removeDuplicates()
            .debounce(for: .milliseconds(400), scheduler: RunLoop.main)
            .sink { [weak self] text in
                if text.isEmpty {
                    Task { await self?.fetchTitles() }
                } else {
                    self?.search(for: text)
                }
            }
            .store(in: &cancellables)
        
        $showMovies
            .sink { [weak self] showMovies in
                self?.screenTitle = showMovies ? "Movie Search" : "TV Show Search"
                self?.type = showMovies ? .movie : .tv
                Task { await self?.fetchTitles() }
            }
            .store(in: &cancellables)
    }
    
    func fetchTitles() async {
        titles = (try? await titlesService.getTrendingTitles(type: type) ) ?? []
    }
    
    func didSelectTitle(_ title: Title) {
        print("\(#function) - \(title.title)")
        coordinator.didSelectTitle(title)
    }
    
    func search(for text: String) {
        print("\(#function) - \(text)")
        Task {
            titles = (try? await titlesService.searchTitles(type: type, name: text)) ?? []
        }
    }
}

protocol SearchViewModel: ObservableObject {
    var titles: [Title] { get }
    var searchText: String { get set }
    var screenTitle: String { get }
    var showMovies: Bool { get set }
    
    func didSelectTitle(_ title: Title)
}

struct SearchView<ViewModel: SearchViewModel>: View {
    private let columns = Array(repeating: GridItem(.flexible()), count: 3)
    @StateObject var viewModel: ViewModel
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(viewModel.titles) { title in
                    ZStack() {
                        Rectangle()
                            .fill(Color.clear)
                            .aspectRatio(2.0 / 3.0, contentMode: .fit)
                        
                        AsyncImage(url: URL(string: title.posterPath ?? "")) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFit()
                            case .failure(let error):
                                let _ = print(error)
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .foregroundStyle(.secondary)
                            @unknown default:
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .cornerRadius(8)
                    .onTapGesture {
                        viewModel.didSelectTitle(title)
                    }
                }
            }
            .padding()
        }
        .searchable(text: $viewModel.searchText, placement: .automatic)
        .navigationTitle(viewModel.screenTitle)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    viewModel.showMovies.toggle()
                } label: {
                    Image(systemName: viewModel.showMovies ? "movieclapper" : "tv")
                }
            }
        }
    }
}

#Preview {
    SearchView(viewModel: MockSearchViewModel())
}
