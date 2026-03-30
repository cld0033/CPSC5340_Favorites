////
////  CitiesView.swift
////  favorites
////
////  Created by Chester Davidson on 3/29/26.
////

import SwiftUI

struct CitiesView: View {
    
    @EnvironmentObject var favorites: FavoritesViewModel
    @Binding var searchText: String
    var showFavoritesOnly: Bool = false
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                
                if filteredCities.isEmpty {
                    Text("No favorites found")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ForEach(filteredCities) { city in
                        CityCardView(city: city)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
    
    private var filteredCities: [CityModel] {
        let base = showFavoritesOnly
            ? favorites.cities.filter { $0.isFavorite }
            : favorites.cities
        
        if searchText.isEmpty {
            return base
        } else {
            return base.filter {
                $0.cityName.lowercased().contains(searchText.lowercased())
            }
        }
    }
}

struct CitiesView_Previews: PreviewProvider {
    static var previews: some View {
        CitiesView(searchText: .constant(""), showFavoritesOnly: true)
            .environmentObject(FavoritesViewModel())
    }
}

