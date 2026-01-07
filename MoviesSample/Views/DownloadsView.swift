//
//  DownloadsView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine
import SwiftData

class MockDownloadsViewCoordinator: DwonloadsViewCoordinator {
    func didSelectTitle(_ title: Title) {
        print("\(#function) - \(title.title)")
    }
    func didSaveTitle(_ title: Title) {
        print("\(#function) - \(title.title)")
    }
}

protocol DwonloadsViewCoordinator: AnyObject {
    func didSelectTitle(_ title: Title)
    func didSaveTitle(_ title: Title)
}

class MockDownloadsViewModel: DownloadsViewModel {
    @Published var titles: [Title] = []
    private let coordinator = MockDownloadsViewCoordinator()
    
    init() {
        titles = Title.samples
    }
    
    func didTapTitle(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didTapDelete(_ title: Title) {
        print("\(#function) - \(title.title)")
    }
    
    func setContext(_ context: ModelContext) {
        fatalError("not implemented")
    }
}

class DownloadsViewModelImpl: DownloadsViewModel {
    @Published var titles: [Title] = []
    private let coordinator: DwonloadsViewCoordinator
    private var databaseManager: TitleDatabaseManager?
    
    init(coordinator: DwonloadsViewCoordinator) {
        self.coordinator = coordinator
    }
    
    func didTapTitle(_ title: Title) {
        coordinator.didSelectTitle(title)
    }
    
    func didTapDelete(_ title: Title) {
        databaseManager?.delete(title)
        fetch()
    }

    func setContext(_ context: ModelContext) {
        databaseManager = TitleDatabaseManagerImpl(context: context)
        fetch()
    }

    func fetch() {
        titles = databaseManager?.fetchAll() ?? []
    }
}

protocol DownloadsViewModel: ObservableObject {
    var titles: [Title] { get }
    
    func didTapTitle(_ title: Title)
    func didTapDelete(_ title: Title)
    
    func setContext(_ context: ModelContext)
}

struct DownloadsView<ViewModel: DownloadsViewModel>: View {
    @StateObject var viewModel: ViewModel
    @Environment(\.modelContext) private var context
    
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
            .swipeActions(edge: .trailing) {
                Button {
                    withAnimation {
                        viewModel.didTapDelete(title)
                    }
                } label: {
                    Label("Delete", systemImage: "trash")
                }
                .tint(.red)
            }
        }
        .onAppear() {
            viewModel.setContext(context)
        }
    }
}

#Preview {
    DownloadsView(viewModel: MockDownloadsViewModel())
}
