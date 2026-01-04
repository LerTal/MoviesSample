//
//  HomeView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI

struct HomeView: View {
    let spacerValue = 15.0
    
    var body: some View {
        ScrollView {
            VStack {
                HorizontalList(title: "Trending Movies")
                Spacer(minLength: spacerValue)
                HorizontalList(title: "Trending TV Shows")
                Spacer(minLength: spacerValue)
                HorizontalList(title: "Top Rated Movies")
                Spacer(minLength: spacerValue)
                HorizontalList(title: "Top Rated TV Shows")
            }
        }
    }
}

struct HorizontalList:View {
    let title: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title2)
                .bold()
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(1...10, id: \.self) { i in
                        ZStack {
                            Text("Item \(i)")
                        }
                        .frame(width: 100, height: 120)
                        .background(Color.blue)
                        .clipShape(.rect(cornerRadius: 12))
                        .onTapGesture {
                            print("tapped item \(title)_\(i)")
                            //TODO: add action
                        }
                    }
                }
            }
            .frame(height: 120)
        }
        .padding(5)
    }
}

#Preview {
    HomeView()
}
