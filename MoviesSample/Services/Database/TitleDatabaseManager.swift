//
//  TitleDatabaseManager.swift
//  MoviesSample
//
//  Created by Tal L on 07/01/2026.
//

import Foundation
import SwiftData

protocol TitleDatabaseManager {
    func fetchAll() -> [Title]
    func save(_ title: Title)
    func delete(_ title: Title)
}

@MainActor
class TitleDatabaseManagerImpl: TitleDatabaseManager {
    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    // MARK: - Fetch
    func fetchAll() -> [Title] {
        let descriptor = FetchDescriptor<TitleModel>(sortBy: [.init(\.title)])
        let models = (try? context.fetch(descriptor)) ?? []
        return models.map { $0.getTitle() }
    }

    // MARK: - Save
    func save(_ title: Title) {
        // We check if it exists first to avoid duplicates
        if let existing = findModel(by: title.id) {
            // Update existing model instead of creating new one
            existing.title = title.title
            existing.releaseDate = title.releaseDate
            // ... update other fields
        } else {
            // Create brand new model
            let newModel = TitleModel(from: title)
            context.insert(newModel)
        }
        try? context.save()
    }

    // MARK: - Delete
    func delete(_ title: Title) {
        if let modelToDelete = findModel(by: title.id) {
            context.delete(modelToDelete)
            try? context.save()
        }
    }

    // MARK: - Helper
    private func findModel(by id: String) -> TitleModel? {
        let descriptor = FetchDescriptor<TitleModel>(
            predicate: #Predicate<TitleModel> { $0.id == id }
        )
        return try? context.fetch(descriptor).first
    }
}
