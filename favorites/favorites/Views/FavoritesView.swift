import SwiftUI

struct FavoritesView: View {
    
    @State private var selectedCategory: ContentCategory = .cities
    @State private var searchText: String = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                
                // Category Picker
                Picker("Categories", selection: $selectedCategory) {
                    ForEach(ContentCategory.allCases, id: \.self) { category in
                        Text(category.rawValue).tag(category)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                // Content
                selectedContentView()
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search favorites")
        }
    }
    
    @ViewBuilder
    private func selectedContentView() -> some View {
        switch selectedCategory {
        case .cities:
            CitiesView(searchText: $searchText, showFavoritesOnly: true)
            
        case .hobbies:
            HobbiesView(searchText: $searchText, showFavoritesOnly: true)
            
        case .books:
            BooksView(searchText: $searchText, showFavoritesOnly: true)
        }
    }
}

struct FavoritesView_Previews: PreviewProvider {
    static var previews: some View {
        FavoritesView()
            .environmentObject(FavoritesViewModel())
    }
}
