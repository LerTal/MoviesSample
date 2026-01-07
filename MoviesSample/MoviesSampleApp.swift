//
//  MoviesSampleApp.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI
internal import Combine
import SwiftData


@main
struct MoviesSampleApp: App {
    @StateObject var appCoordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
//            ContentView()
            
            CoordinatorView(appCoordinator: appCoordinator)
        }
        .modelContainer(for: TitleModel.self)
    }
}
