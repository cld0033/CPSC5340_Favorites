////
////  BooksView.swift
////  favorites
////
////  Created by Chester Davidson on 3/29/26.
////

import SwiftUI

struct BooksView: View {
    
    @EnvironmentObject var favorites: FavoritesViewModel
    @Binding var searchText: String
    var showFavoritesOnly: Bool = false
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                
                if filteredBooks.isEmpty {
                    Text("No favorites found")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ForEach(filteredBooks) { book in
                        BookRowView(book: book)
                    }
                }
            }
            .padding(.horizontal)
        }
    }

    private var filteredBooks: [BookModel] {
        let base = showFavoritesOnly
            ? favorites.books.filter { $0.isFavorite }
            : favorites.books
        
        if searchText.isEmpty {
            return base
        } else {
            return base.filter {
                $0.bookTitle.lowercased().contains(searchText.lowercased())
            }
        }
    }
}

struct BooksView_Previews: PreviewProvider {
    static var previews: some View {
        BooksView(searchText: .constant(""), showFavoritesOnly: false)
            .environmentObject(FavoritesViewModel())
    }
}
