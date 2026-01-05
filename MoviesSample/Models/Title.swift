//
//  Movie.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import Foundation

struct Title: Identifiable, Hashable {
    let id: String
    let title: String
    let year: Int
    let imagePath: String?
    let info: String
}

extension Title {
    
    static var samples: [Self] {
        [
            Self(
                id: "1",
                title: "Inception",
                year: 2010,
                imagePath: "inception.jpg",
                info: "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a CEO."
            ),
            Self(
                id: "2",
                title: "The Matrix",
                year: 1999,
                imagePath: "the-matrix.jpg",
                info: "A computer hacker learns about the true nature of his reality and his role within a group of rebels fighting to liberate it from the clutches of powerful entities."
            ),
            Self(
                id: "3",
                title: "Interstellar",
                year: 2014,
                imagePath: "interstellar.jpg",
                info: "A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival, revealing the dark secrets of the universe."
            ),
            Self (
                id: "4",
                title: "Parasite",
                year: 2019,
                imagePath: "parasite.jpg",
                info: "The wealthy industrialist Tony Stark is also secretly a genius and an heir to the Stark Industries fortune. He keeps it hidden from the public and even his closest allies."
            ),
            Self (
                id: "5",
                title: "The Lion King",
                year: 1994,
                imagePath: "the-lion-king.jpg",
                info: "A young lion prince flees his kingdom to find the one thing he was searching for his entire life: his father, the legendary King Mufasa."
            ),
            Self (
                id: "6",
                title: "The Godfather",
                year: 1972,
                imagePath: "the-godfather.jpg",
                info: "The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son."
            )
        ]
    }
}
