//
//  HobbyRowView.swift
//  favorites
//
//  Created by Chester Davidson on 3/28/26.
//

import SwiftUI

struct HobbyRowView: View {
    let hobby : HobbyModel
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        HStack {
            Text(hobby.hobbyIcon)
                .font(.title2)
            Text(hobby.hobbyName)
                .font(.body)
            
            Spacer()
            
            Button(action: {
                favorites.toggleFavoriteHobbies(hobby: hobby)
            }) {
                Image(systemName: hobby.isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(hobby.isFavorite ? .red : .gray)
            }
        }
    }
}

struct HobbyRowView_Previews: PreviewProvider {
    static var previews: some View {
        HobbyRowView(hobby: HobbyModel(id: 1, hobbyName: "Hiking", hobbyIcon: " 🥾"))
    }
}
