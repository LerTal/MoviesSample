//
//  Movie.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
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

struct Title: Identifiable, Hashable, Sendable {
    var id: String
    var title: String
    var releaseDate: String?
    var info: String?
    var posterPath: String?
}

extension Title {
    
    static var samples: [Title] {
        [
            Title(
                id: "83533",
                title: "Avatar: Fire and Ash",
                releaseDate: "2025-12-17",
                info: "In the wake of the devastating war against the RDA and the loss of their eldest son, Jake Sully and Neytiri face a new threat on Pandora: the Ash People, a violent and power-hungry Na\'vi tribe led by the ruthless Varang. Jake\'s family must fight for their survival and the future of Pandora in a conflict that pushes them to their emotional and physical limits.",
                posterPath: "https://image.tmdb.org/t/p/w500/cf7hE1ifY4UNbS25tGnaTyyDrI2.jpg"
            ),
            Title(
                id: "1252037",
                title: "The Tank",
                releaseDate: Optional("2025-09-18"),
                info: Optional("A German Tiger tank crew is sent on a dangerous mission to rescue the missing officer Paul von Hardenburg from a top-secret bunker behind enemy lines. As they make their way through the lethal no-man\'s land, they must confront not only the enemy, but also their own fears and inner demons. Fueled by the Wehrmacht\'s methamphetamine, their mission increasingly becomes a journey into the heart of darkness."),
                posterPath: Optional("https://image.tmdb.org/t/p/w500/65Jr1JAgWlu9em8zHhAfrNJJQBt.jpg")),
            Title(
                id: "1242898",
                title: "Predator: Badlands",
                releaseDate: "2025-11-05",
                info: "Cast out from his clan, a young Predator finds an unlikely ally in a damaged android and embarks on a treacherous journey in search of the ultimate adversary.",
                posterPath: "https://image.tmdb.org/t/p/w500/pHpq9yNUIo6aDoCXEBzjSolywgz.jpg"
            ),
            Title(
                id: "1084242",
                title: "Zootopia 2",
                releaseDate: "2025-11-26",
                info: "After cracking the biggest case in Zootopia\'s history, rookie cops Judy Hopps and Nick Wilde find themselves on the twisting trail of a great mystery when Gary De\'Snake arrives and turns the animal metropolis upside down. To crack the case, Judy and Nick must go undercover to unexpected new parts of town, where their growing partnership is tested like never before.",
                posterPath: "https://image.tmdb.org/t/p/w500/bjUWGw0Ao0qVWxagN3VCwBJHVo6.jpg"
            ),
            Title(
                id: "1511417",
                title: "Bāhubali: The Epic",
                releaseDate: "2025-10-29",
                info: "When a mysterious child is found by a tribal couple near a roaring waterfall, they raise him as their own. As he grows, Sivudu is drawn to the world beyond the cliffs, where he discovers the ancient kingdom of Mahishmati, ruled by a cruel tyrant, haunted by rebellion, and bound to his past. What begins as a quest for love soon unravels a legacy of betrayal, sacrifice, and a forgotten prince.",
                posterPath: "https://image.tmdb.org/t/p/w500/4sLSorDKKDN944kWngxgQlpdDeg.jpg"
            ),
            Title(
                id: "1131759",
                title: "Omniscient Reader: The Prophecy",
                releaseDate: "2025-07-23",
                info: "Kim Dok-ja, an ordinary man in his 20s, is the only reader of an obscure web novel titled \"Three Ways to Survive the Apocalypse\". After having read the last chapter, the novel suddenly becomes reality, and its omnipotent hero Yu Jung-hyeok appears before Kim. As the only person who knows how to survive in this world, Kim and his companions strive to save the world by writing his own, new ending.",
                posterPath: "https://image.tmdb.org/t/p/w500/3R3dXO2nm8JyR5NG7SEfii7RzlV.jpg"
            ),
            Title(
                id: "1311031",
                title: "Demon Slayer: Kimetsu no Yaiba Infinity Castle",
                releaseDate: "2025-07-18",
                info: "The Demon Slayer Corps are drawn into the Infinity Castle, where Tanjiro, Nezuko, and the Hashira face terrifying Upper Rank demons in a desperate fight as the final battle against Muzan Kibutsuji begins.",
                posterPath: "https://image.tmdb.org/t/p/w500/fWVSwgjpT2D78VUh6X8UBd2rorW.jpg"
            ),
            Title(
                id: "628847",
                title: "Trap House",
                releaseDate: "2025-11-14",
                info: "An undercover DEA agent and his partner embark on a game of cat and mouse with an audacious, and surprising group of thieves - their own rebellious teenagers, who have begun robbing from a dangerous cartel, using their parents\' tactics and top-secret intel to do it.",
                posterPath: "https://image.tmdb.org/t/p/w500/6tpAPeuuqbVnYWWPoOLEDLSBU7a.jpg"
            )
        ]
    }
}
