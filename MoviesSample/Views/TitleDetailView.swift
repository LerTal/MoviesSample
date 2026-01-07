//
//  TitleDetailView.swift
//  MoviesSample
//
//  Created by Tal L on 05/01/2026.
//

import SwiftUI
internal import Combine
import SwiftData

class MockTitleDetailViewModel: TitleDetailViewModel {
    @Published var title: Title
    private let coordinator: TabCoordinator
    
    init() {
        self.title = Title.samples[3]
        self.coordinator = TabCoordinator(appCoordinator: .init())
    }
    
    func save(using context: ModelContext) {
        print("\(#function) - \(title.title)")
    }
    func save() {
        print("\(#function) - \(title.title)")
    }
    
    func setContext(_ context: ModelContext) {
        print("\(#function)")
    }
}

class TitleDetailViewModelImpl: TitleDetailViewModel {
    @Published var title: Title
    private let coordinator: TabCoordinator
    private var databaseManager: TitleDatabaseManager?
    
    init(title: Title, coordinator: TabCoordinator) {
        self.title = title
        self.coordinator = coordinator
    }
    
    func save() {
        databaseManager?.save(title)
    }

    func setContext(_ context: ModelContext) {
        databaseManager = TitleDatabaseManagerImpl(context: context)
    }
}

protocol TitleDetailViewModel: ObservableObject {
    var title: Title { get }
    
    func save()
    func setContext(_ context: ModelContext)
}

struct TitleDetailView<ViewModel: TitleDetailViewModel>: View {
    @StateObject var viewModel: ViewModel
    @Environment(\.modelContext) private var context
    
    var body: some View {
        ScrollView {
            VStack(spacing: 4) {
                AsyncImage(url: URL(string: viewModel.title.posterPath ?? "")) { image in
                image
                    .resizable()
                    .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                
                Text(viewModel.title.title)
                    .font(.title2)
                    .bold()
                
                Text(viewModel.title.releaseDate ?? "--")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(viewModel.title.info ?? "--")
                    .padding(.top, 12)
            }
            .padding(.horizontal)
        }
        .toolbar {
            Button {
                viewModel.save()
                // TODO: maybe show popup
                // TODO: maybe navigate back
            } label: {
                Text("Save")
            }
        }
        .onAppear() {
            viewModel.setContext(context)
        }
    }
}

#Preview {
    TitleDetailView(viewModel: MockTitleDetailViewModel())
}
