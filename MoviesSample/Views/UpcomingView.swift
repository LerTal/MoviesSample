//
//  UpcomingView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine

class UpcomingViewModelImpl: UpcomingViewModel {
    @Published var titles: [Title] = []
    
    private let coordinator: TabCoordinator
    
    init(coordinator: TabCoordinator) {
        self.coordinator = coordinator
        fetchUpcomingTitles()
    }
    
    private func fetchUpcomingTitles() { // TODO: async
        titles = Title.samples
    }
        
    func didTapTitle(_ title: Title) {
        print("\(#function) - \(title.title)")
    }
}

protocol UpcomingViewModel: ObservableObject {
    var titles: [Title] { get }
    
    func didTapTitle(_ title: Title)
}

struct UpcomingView<ViewModel: UpcomingViewModel>: View {
    @StateObject var viewModel: ViewModel
    
    var body: some View {
        List(viewModel.titles) { title in
            ZStack {
                HStack() {
                    Rectangle() // TODO: Image placeholder
                        .fill(.blue)
                        .frame(width: 80)
                        .cornerRadius(8)
                    
                    VStack(alignment: .leading) {
                        Text(title.title)
                            .font(.headline)
                            .foregroundColor(.primary)
                        Text("\(title.year)")
                            .font(.headline)
                            .foregroundColor(.primary)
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
    }
}

#Preview {
    let viewModel = UpcomingViewModelImpl(
        coordinator: TabCoordinator(appCoordinator: .init())
    )
    UpcomingView(viewModel: viewModel)
}
