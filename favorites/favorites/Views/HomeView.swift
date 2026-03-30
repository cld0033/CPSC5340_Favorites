//
//  SwiftUIView.swift
//  favorites
//
//  Created by Chester Davidson on 3/28/26.
//

import SwiftUI

enum ContentCategory : String, CaseIterable {
    case cities = "Cities"
    case hobbies = "Hobbies"
    case books = "Books"
}
struct HomeView: View {
    
    @State private var selectedCategory: ContentCategory = .cities
    @State private var searchText: String = ""
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                Picker("Categories", selection: $selectedCategory) {
                    ForEach(ContentCategory.allCases, id: \.self) {
                        category in Text(category.rawValue).tag(category)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)
            
                selectedContentView()
            }
            .navigationTitle("Browse")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search")
        }
    }
    
    @ViewBuilder
    private func selectedContentView() -> some View {
        switch selectedCategory {
        case .cities:
            CitiesView(searchText: $searchText, showFavoritesOnly: false)
            
        case .hobbies:
            HobbiesView(searchText: $searchText, showFavoritesOnly: false)
            
        case .books:
            BooksView(searchText: $searchText, showFavoritesOnly: false)
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
            .environmentObject(FavoritesViewModel())
    }
}
