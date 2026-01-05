//
//  UpcomingView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI

struct UpcomingView: View {
    private let moceMovies: [Movie] = [
        Movie(id: UUID().uuidString, title: "movie 1", year: 1999, imagePath: nil, info: "some info some info some info some info some info some info some info"),
        Movie(id: UUID().uuidString, title: "movie 2", year: 2002, imagePath: nil, info: "some info some info some info some info some info some info some info"),
        Movie(id: UUID().uuidString, title: "movie 3", year: 2013, imagePath: nil, info: "some info some info some info some info some info some info some info"),
        Movie(id: UUID().uuidString, title: "movie 4", year: 1999, imagePath: nil, info: "some info some info some info some info some info some info some info"),
        Movie(id: UUID().uuidString, title: "movie 5", year: 1987, imagePath: nil, info: "some info some info some info some info some info some info some info"),
        Movie(id: UUID().uuidString, title: "movie 6", year: 1994, imagePath: nil, info: "some info some info some info some info some info some info some info")
    ]
    
    var body: some View {
        List(moceMovies) { movie in
            ZStack {
                HStack() {
                    Rectangle() // TODO: Image placeholder
                        .fill(.blue)
                        .frame(width: 80)
                        .cornerRadius(8)
                    
                    VStack(alignment: .leading) {
                        Text(movie.title)
                            .font(.headline)
                            .foregroundColor(.primary)
                        Text("\(movie.year)")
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
                    print("tapped on \(movie.title)")
                } label: {
                    EmptyView()
                }
            }
            .frame(height: 120)
        }
    }
}

#Preview {
    UpcomingView()
}
