//
//  SwiftUIView.swift
//  favorites
//
//  Created by Chester Davidson on 3/28/26.
//

import SwiftUI

struct SettingsView: View {
    
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    @State private var showResetAlert: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header : Text("Appearance")) {
                    Toggle(isOn: $isDarkMode) {
                        Label("Dark Mode", systemImage: "moon.fill")
                    }
                }
                Section {
                    Button() {
                        showResetAlert = true
                    } label: {
                        Label("Clear All Favorites", systemImage: "trash")
                    }
                }
                .alert("", isPresented: $showResetAlert) {
                    Button("Clear", role: .destructive) {
                        favoritesViewModel.clearAllFavorites()
                    }
                    Button("Cancel", role: .cancel) {}
                } message: {
                    Text("All favorties will be deleted")
                }
            }
            .navigationTitle("Settings")
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
