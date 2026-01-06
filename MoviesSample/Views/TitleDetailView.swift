//
//  TitleDetailView.swift
//  MoviesSample
//
//  Created by Tal L on 05/01/2026.
//

import SwiftUI
internal import Combine

class TitleDetailViewModelImpl: TitleDetailViewModel {
    @Published var title: Title
    private let coordinator: TabCoordinator
    
    init(title: Title, coordinator: TabCoordinator) {
        self.title = title
        self.coordinator = coordinator
    }
    
    func back() {
        print("\(#function)")
    }
}

protocol TitleDetailViewModel: ObservableObject {
    var title: Title { get }
    
    func back()
}

struct TitleDetailView<ViewModel: TitleDetailViewModel>: View {
    @StateObject var viewModel: ViewModel
    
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
    }
}

#Preview {
    let viewModel = TitleDetailViewModelImpl(
        title: Title.samples[3],
        coordinator: TabCoordinator(appCoordinator: .init())
    )
    TitleDetailView(viewModel: viewModel)
}
