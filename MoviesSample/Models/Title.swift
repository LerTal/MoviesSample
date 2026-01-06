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
    let releaseDate: String?
    let info: String?
    let posterPath: String?
}

extension Title {
    
    static var samples: [Self] {
        [
            Self(
                id: "1",
                title: "Inception",
                releaseDate: "10.02.2010",
                info: "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a CEO.",
                posterPath: "inception.jpg"
            ),
            Self(
                id: "2",
                title: "The Matrix",
                releaseDate: "18.10.1999",
                info: "A computer hacker learns about the true nature of his reality and his role within a group of rebels fighting to liberate it from the clutches of powerful entities.",
                posterPath: "the-matrix.jpg"
            ),
            Self(
                id: "3",
                title: "Interstellar",
                releaseDate: "02.07.2014",
                info: "A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival, revealing the dark secrets of the universe.",
                posterPath: "interstellar.jpg"
            ),
            Self (
                id: "4",
                title: "Parasite",
                releaseDate: "23.01.2019",
                info: "The wealthy industrialist Tony Stark is also secretly a genius and an heir to the Stark Industries fortune. He keeps it hidden from the public and even his closest allies.",
                posterPath: "parasite.jpg"
            ),
            Self (
                id: "5",
                title: "The Lion King",
                releaseDate: "08.13.1994",
                info: "A young lion prince flees his kingdom to find the one thing he was searching for his entire life: his father, the legendary King Mufasa.",
                posterPath: "the-lion-king.jpg"
            ),
            Self (
                id: "6",
                title: "The Godfather",
                releaseDate: "01.19.1972",
                info: "The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son.",
                posterPath: "the-godfather.jpg"
            )
        ]
    }
}
