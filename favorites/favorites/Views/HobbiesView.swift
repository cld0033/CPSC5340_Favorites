////
////  HobbiesView.swift
////  favorites
////
////  Created by Chester Davidson on 3/29/26.
////

import SwiftUI

struct HobbiesView: View {
    
    @EnvironmentObject var favorites: FavoritesViewModel
    @Binding var searchText: String
    var showFavoritesOnly: Bool = false
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                
                if filteredHobbies.isEmpty {
                    Text("No favorites found")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ForEach(filteredHobbies) { hobby in
                        HobbyRowView(hobby: hobby)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var filteredHobbies: [HobbyModel] {
        let base = showFavoritesOnly
            ? favorites.hobbies.filter { $0.isFavorite }
            : favorites.hobbies
        
        if searchText.isEmpty {
            return base
        } else {
            return base.filter {
                $0.hobbyName.lowercased().contains(searchText.lowercased())
            }
        }
    }
}

struct HobbiesView_Previews: PreviewProvider {
    static var previews: some View {
        HobbiesView(searchText: .constant(""), showFavoritesOnly: false)
            .environmentObject(FavoritesViewModel())
    }
}
