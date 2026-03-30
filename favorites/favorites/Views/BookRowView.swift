//
//  BookRowView.swift
//  favorites
//
//  Created by Chester Davidson on 3/29/26.
//

import SwiftUI

struct BookRowView: View {
    let book : BookModel
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        HStack {
            
            VStack(alignment: .leading, spacing: 4) {
                 Text(book.bookTitle)
                     .font(.headline)
                     .lineLimit(1)
                 
                 Text(book.bookAuthor)
                     .font(.subheadline)
                     .foregroundColor(.secondary)
                     .lineLimit(1)
             }
            
            Spacer()
            
            Button(action: {
                favorites.toggleFavoriteBooks(book: book)
            }) {
                Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(book.isFavorite ? .red : .gray)
            }
        }
        .padding(.vertical, 6)
    }
}

struct BookRowView_Previews: PreviewProvider {
    static var previews: some View {
        BookRowView(book: BookModel(id: 1, bookTitle: "To Kill a Mockingbird", bookAuthor: "Harper Lee"))
    }
}
