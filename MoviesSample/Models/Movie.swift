//
//  Movie.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import Foundation

struct Movie: Identifiable {
    let id: String
    let title: String
    let year: Int
    let imagePath: String?
    let info: String
}
