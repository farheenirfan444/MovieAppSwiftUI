//
//  SearchMovieScreen.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 13/03/2026.
//

import SwiftUI

struct SearchMovieScreen: View {
    
    
    
    @State var searchQuery: String = ""
    @StateObject private var viewModel = SearchMovieViewModel()
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 25) {
                header
                recentSearchsection
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
    
    var header: some View {
        HStack(spacing: 15) {

            Button {
                viewModel.loadSearchResults(for: searchQuery)
            } label: {
                Image(systemName: "magnifyingglass")
                    .headerButtonStyle(padding: Spacing.medium)
            }
            
            HStack {
                TextField("Search any movies name here", text: $searchQuery)
                    .foregroundColor(.white)
                    .onSubmit {
                        viewModel.loadSearchResults(for: searchQuery)
                        print("I am search text")
                        print(searchQuery)
                    }
                    .placeholder(when: searchQuery.isEmpty) {
                        Text("Search any movies name here")
                            .foregroundColor(.gray)
                            .cornerRadius(30)
                    }
                
                Image(systemName: "line.3.horizontal.decrease")
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 15)
            .frame(height: 50)
            .background(Color.cardBackground)
            .cornerRadius(30)
        }
    }
    
    var recentSearchsection: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Recent search")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(viewModel.movies, id: \.id) { movie in
                        MovieCard(movie: movie)
                    }
                }
            }
        }
    }
}


extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content) -> some View {
            ZStack(alignment: alignment) {
                placeholder().opacity(shouldShow ? 1 : 0)
                self
            }
        }
}

#Preview {
    SearchMovieScreen()
}
