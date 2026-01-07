//
//  TitleModel.swift
//  MoviesSample
//
//  Created by Tal L on 07/01/2026.
//

import Foundation
import SwiftData

@Model
final class TitleModel {
    var id: String
    var title: String
    var releaseDate: String?
    var info: String?
    var posterPath: String?
    
    init(id: String, title: String, releaseDate: String?, info: String?, posterPath: String?) {
        self.id = id
        self.title = title
        self.releaseDate = releaseDate
        self.info = info
        self.posterPath = posterPath
    }
    
    init(from: Title) {
        self.id = from.id
        self.title = from.title
        self.releaseDate = from.releaseDate
        self.info = from.info
        self.posterPath = from.posterPath
    }
    
    func getTitle() -> Title {
        .init(id: id, title: title, releaseDate: releaseDate, info: info, posterPath: posterPath)
    }
}
