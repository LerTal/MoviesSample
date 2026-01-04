//
//  SearchView.swift
//  MoviesSample
//
//  Created by Tal L on 04/01/2026.
//

import SwiftUI

struct SearchView: View {
    let columns = Array(repeating: GridItem(.flexible()), count: 3)

      var body: some View {
          ScrollView {
              LazyVGrid(columns: columns, spacing: 16) {
                  ForEach(0x1f600...0x1f679, id: \.self) { value in
                      VStack(spacing: 8) {
                          Text(String(format: "%X", value))
                              .font(.caption)

                          Text(emoji(value))
                              .font(.largeTitle)
                          
                          Spacer()
                      }
                      .frame(maxWidth: .infinity)
                      .aspectRatio(3.0 / 5.0, contentMode: .fit)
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
