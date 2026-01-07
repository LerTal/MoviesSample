//
//  UpcomingView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine

class MockUpcomingViewCoordinator: UpcomingViewCoordinator {
    func didSelectTitle(_ title: Title) {
        print("Selected title: \(title.title)")
    }
}

protocol UpcomingViewCoordinator: AnyObject {
    func didSelectTitle(_ title: Title)
}

class MockUpcomingViewModel: UpcomingViewModel {
    @Published var titles: [Title] = []
    private(set) var screenTitle: String = "Upcoming Movies"
    private let coordinator: UpcomingViewCoordinator
    
    init(coordinator: UpcomingViewCoordinator = MockUpcomingViewCoordinator()) {
        self.coordinator = coordinator
        fetchUpcomingTitles()
    }
    
    private func fetchUpcomingTitles() {
        titles = Title.samples
    }
        
    func didTapTitle(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
}

class UpcomingViewModelImpl: UpcomingViewModel {
    @Published var titles: [Title] = []
    private(set) var screenTitle: String = "Upcoming Movies"
    private let coordinator: UpcomingViewCoordinator
    private let titlesService: TitlesService
    
    init(coordinator: UpcomingViewCoordinator, titlesService: TitlesService) {
        self.coordinator = coordinator
        self.titlesService = titlesService
        Task {
            await fetchUpcomingTitles()
        }
    }
    
    private func fetchUpcomingTitles() async {
        titles = (try? await titlesService.getUpcomingTitles()) ?? []
    }
        
    func didTapTitle(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
}

protocol UpcomingViewModel: ObservableObject {
    var titles: [Title] { get }
    var screenTitle: String { get }
    
    func didTapTitle(_ title: Title)
}

struct UpcomingView<ViewModel: UpcomingViewModel>: View {
    @StateObject var viewModel: ViewModel
    
    var body: some View {
        List(viewModel.titles) { title in
            ZStack {
                HStack() {
                    AsyncImage(url: URL(string: title.posterPath ?? "")) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 80)
                    .cornerRadius(8)
                    
                    VStack(alignment: .leading) {
                        Text(title.title)
                            .font(.headline)
                            .foregroundColor(.primary)
                        if let releaseDate = title.releaseDate {
                            Text(releaseDate)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    
                    Spacer()
                }
                
                HStack(alignment: .center) {
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                
                Button {
                    viewModel.didTapTitle(title)
                } label: {
                    EmptyView()
                }
            }
            .frame(height: 120)
        }
        .navigationTitle(viewModel.screenTitle)
    }
}

#Preview {
    UpcomingView(viewModel: MockUpcomingViewModel())
}
