//
//  TitleDetailView.swift
//  MoviesSample
//
//  Created by Tal L on 05/01/2026.
//

import SwiftUI

struct TitleDetailView: View {
    let title: Title = Title.samples.first!
    let image = UIImage(named: "Jaws112")!
    
    var body: some View {
        ScrollView {
            VStack(spacing: 4) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                
                Text(title.title)
                    .font(.title2)
                    .bold()
                
                Text("\(title.year.formatted(.number.grouping(.never)))")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(title.info)
                    .padding(.top, 12)
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    TitleDetailView()
}
