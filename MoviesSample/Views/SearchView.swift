//
//  SearchView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI

struct SearchView: View {
    let columns = Array(repeating: GridItem(.flexible()), count: 3)
    let image = UIImage(named: "Jaws112")!

      var body: some View {
          ScrollView {
              LazyVGrid(columns: columns, spacing: 8) {
                  ForEach(0x1f600...0x1f679, id: \.self) { value in
                      VStack(spacing: 8) {
                          Image(uiImage: image)
                              .resizable()
                              .scaledToFit()
                      }
                      .frame(maxWidth: .infinity)
                      .aspectRatio(2.0 / 3.0, contentMode: .fit)
                      .background(.blue)
                      .cornerRadius(8)
                      .onTapGesture {
                          print("tapped on \(String(format: "%X", value))")
                              //TODO: impliment action
                      }
                  }
              }
              .padding()
          }
      }

       private func emoji(_ value: Int) -> String {
           guard let scalar = UnicodeScalar(value) else { return "?" }
           return String(Character(scalar))
       }
}

#Preview {
    SearchView()
}
