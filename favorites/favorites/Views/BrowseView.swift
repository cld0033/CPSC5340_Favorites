//
//  BrowseView.swift
//  favorites
//
//  Created by Chester Davidson on 3/29/26.
//

import SwiftUI

struct BrowseView: View {
    @State var selectedCategory: ContentCategory = .cities
    @Binding var searchText: String
    @EnvironmentObject var favorites: FavoritesViewModel
    
    var body: some View {
        VStack {
            Picker("Categories", selection: $selectedCategory) {
                ForEach(ContentCategory.allCases, id: \.self) { category in
                    Text(category.rawValue).tag(category)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            
            selectedContentView()
        }
    }
    
    @ViewBuilder
    private func selectedContentView() -> some View {
        switch selectedCategory {
        case .cities:
            CitiesView(searchText: $searchText)
        case .hobbies:
            HobbiesView(searchText: $searchText)
        case .books:
            BooksView(searchText: $searchText)
        }
    }
}

struct BrowseView_Previews: PreviewProvider {
    static var previews: some View {
        BrowseView(searchText: .constant(""))
    }
}
