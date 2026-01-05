//
//  SearchView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine

class SearchViewModelImpl: SearchViewModel {
    @Published var titles: [Title] = []
    
    private let coordinator: TabCoordinator
    
    init(coordinator: TabCoordinator) {
        self.coordinator = coordinator
        fetchTitles()
    }
    
    func fetchTitles() {
        titles = Title.samples
    }
    
    func didSelectTitle(_ title: Title) {
        print("\(#function) - \(title.title)")
    }
    
    func search(for text: String) {
        print("\(#function) - \(text)")
    }
}

protocol SearchViewModel: ObservableObject {
    var titles: [Title] { get }
    
    func didSelectTitle(_ title: Title)
    func search(for text: String)
}

struct SearchView<ViewModel: SearchViewModel>: View {
    let columns = Array(repeating: GridItem(.flexible()), count: 3)
    let image = UIImage(named: "Jaws112")!
    @StateObject var viewModel: ViewModel
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(viewModel.titles) { title in
                    VStack(spacing: 8) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                    }
                    .frame(maxWidth: .infinity)
                    .aspectRatio(2.0 / 3.0, contentMode: .fit)
                    .background(.blue)
                    .cornerRadius(8)
                    .onTapGesture {
                        viewModel.didSelectTitle(title)
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    let viewModel = SearchViewModelImpl(coordinator: TabCoordinator(appCoordinator: .init()))
    SearchView(viewModel: viewModel)
}
