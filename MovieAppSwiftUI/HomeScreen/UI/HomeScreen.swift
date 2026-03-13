//
//  HomeScreen.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 10/03/2026.
//

import SwiftUI

struct HomeScreen: View {
    
    @StateObject var viewModel = HomeViewModel()
    @State private var selectedTab = 0
    var body: some View {
        ZStack(alignment: .bottom){
            Color.black.ignoresSafeArea()
            ScrollView {
                VStack{
                    headerSection
                    featureSection
                    recomendedSection
                }.padding(.horizontal, Spacing.screenEdge)
            }
            tabBar
        }
        
        .onAppear {
            viewModel.loadMovies()
        }
    }
    
    
    /// This is the code for the header section of screen that containes the following elements: Username text , karangmal text, search button and account button. The username text and karangmal text. are on the left side of the screen. The buttons are on the right side.
    
    var headerSection: some View {
        HStack{
            VStack{
                Text("Hey Farheen")
                    .textStyle(fontSize: FontSize.title)
                
                Text("Karangmal >")
                    .foregroundStyle(Color.accent)
            }
            Spacer()
            
            Button{
                print("Search Button tapped")
            } label:
            {
                Image(systemName: "magnifyingglass")
                    .headerButtonStyle(padding: Spacing.small)
            }
            
            Button {
                print("Logout Button tapped")
            } label:
            {
                Image(systemName: "person")
                    .headerButtonStyle(padding: Spacing.small)
            }
        }
    }
    
    /// This is the code for the feature section of screen that containes the following elements: A background image and description about trending movie. The image is the base for ZStack and the information card is on the top of it.
    
    var featureSection: some View {
        ZStack(alignment: .bottom){
            Image("EvilDeadPoster")
                .resizable()
                .frame(width: 350, height: 280)
                .cornerRadius(30)
            
            HStack{
                VStack(alignment: .leading){
                    Text("TRENDING").foregroundStyle(Color.textColor)
                    Text("Evil Dead").foregroundStyle(Color.textColor)
                    Text("A . ENGLISH").foregroundStyle(Color.textColor)
                    Text("Horror").foregroundStyle(Color.textColor)
                }.padding(Spacing.large)
                
                Spacer()
                
                VStack{
                    Button("Book", action: {print("Booked")})
                        .foregroundStyle(Color.textColor)
                        .padding(15)
                        .background(Color.black)
                        .clipShape(Capsule())
                    Text("2D.3D.4D").foregroundStyle(Color.white)
                }.padding(Spacing.large)
                
            }.frame(width: 300, height: 160)
                .background(Color.cardBackground)
                .cornerRadius(48)
                .offset(y: 30)
        }.padding()
    }
    
    /// This is the code for the recommended movie section of screen that containes the following elements: Text to show recommended movies and a reusable component MovieCard that shows the poster and title of movie.
    
    var recomendedSection: some View {
        
        VStack{
            HStack{
                Text("Recomended Movie")
                    .foregroundStyle(Color.textColor)
                    .bold()
                    .font(.system(size: FontSize.title))
                Spacer()
                Text("See All >").foregroundStyle(Color.red)
            }
            
                let rows: [GridItem] = [GridItem(.fixed(200))]
                ScrollView(.horizontal, showsIndicators: false){
                    LazyHGrid(rows: rows, spacing: 20) {
                        ForEach(viewModel.movies, id: \.id) { movie in
                            NavigationLink(
                                destination: MovieDetailScreen(movieId: movie.id)
                            ) {
                                MovieCard(movie: movie)
                            }
                        }
                    }
                }
        }.padding()
    }
    
    /// This is the code for the Tab bar section of screen that containes the following element.
    
    var tabBar: some View {
        ZStack(alignment: .bottom) {
            HStack {
                ForEach(TabbedItems.allCases, id: \.self) { item in
                    Button {
                        selectedTab = item.rawValue
                    } label: {
                        customTabItem(
                            imageName: item.iconName,
                            title: item.title,
                            isActive: (selectedTab == item.rawValue)
                        )
                    }
                }
            }
            .padding(10)
        }
        .tabBarStyle()
    }
    
    func customTabItem(imageName: String, title: String, isActive: Bool) -> some View {
        HStack(spacing: 10) {
            Spacer()
            Image(systemName: imageName)
                .resizable()
                .renderingMode(.template)
                .foregroundColor(isActive ? .white : .white)
                .frame(width: 20, height: 20)
            
            if isActive {
                Text(title)
                    .textStyle(fontSize: FontSize.body)
                    .bold()
            }
            Spacer()
        }
        .frame(maxWidth: isActive ? .infinity : 60)
        .frame(height: 50)
        .background(
            isActive ?
            LinearGradient(
                gradient: Color.redGradient,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ) :
                LinearGradient(
                    gradient: Color.blackGradient,
                    startPoint: .leading,
                    endPoint: .trailing
                )
        )
        .cornerRadius(30)
    }
}

#Preview {
    NavigationStack {
           HomeScreen()
       }
}
