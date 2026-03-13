//
//  MovieDetailScreen.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 12/03/2026.
//

import SwiftUI

struct MovieDetailScreen: View {
    
    let movieId : Int
    @StateObject var viewModel : MovieDetailViewModel
    
    init(movieId: Int) {
        self.movieId = movieId
        _viewModel = .init(wrappedValue: MovieDetailViewModel(movieId: movieId))
    }
   
    
    var body: some View {
        ZStack(alignment: .top){
            Color.background.edgesIgnoringSafeArea(.all)
            Image("EvilDeadPoster")
                .moviePosterImageStyle(width: 400, height: 480)
                .offset(y: -60)
                .ignoresSafeArea()
            VStack{
                header
                Spacer()
                VStack(alignment: .leading){
                    titleSection
                    Divider().dividerStyle()
                    genreSection
                    Divider().dividerStyle()
                    storySection
                    Divider().dividerStyle()
                    castSection
                }.padding()
                 .background(Color.cardBackground)
                 .cornerRadius(40)
                bookButton
            }.padding(.horizontal, Spacing.screenEdge)
        }
        .onAppear(){
            viewModel.loadMovieDetail()
            viewModel.loadCast()
        }
        
    }
    var header: some View {
        VStack{
            HStack {
                Button{
                    print("Search Button tapped")
                } label:
                {
                    Image(systemName: "magnifyingglass")
                        .headerButtonStyle(padding: Spacing.medium)
                }
                Spacer()
                Button{
                    print("Search Button tapped")
                } label:
                {
                    Image(systemName: "person")
                        .headerButtonStyle(padding: Spacing.medium)
                }
            }
            
        }
    }
    var titleSection: some View {
        HStack{
            VStack(alignment: .leading){
                Text(viewModel.movieDetail?.title ?? "Loading...")
                    .textStyle(fontSize: FontSize.title)
                    .bold()
                Text(viewModel.movieDetail?.genres.first?.name ?? "Loading...")
                    .textStyle(fontSize: FontSize.title)
            }
            Spacer()
            Button {
                print("Watch")
            } label: {
                HStack(spacing: 6) {
                    Text("Watch Trailer")
                    Image(systemName: "play.fill")
                }
            }
            .foregroundStyle(Color.textColor)
            .padding(8)
            .background(
                LinearGradient(
                    gradient: Color.blackGradient,
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .clipShape(Capsule())
        }
    }
    var genreSection: some View {
        VStack(alignment: .leading) {
            HStack{
                VStack(alignment: .leading){
                    Text("Censor rating")
                        .textStyle(fontSize: FontSize.body)
                        .padding(.vertical, Spacing.extraSmall)
                    Text("A")
                        .textStyle(fontSize: FontSize.body)
                }
                Spacer()
                VStack(alignment: .leading){
                    Text("Duration")
                        .textStyle(fontSize: FontSize.body)
                        .padding(.vertical, Spacing.extraSmall)
                    Text(String(viewModel.movieDetail?.runtime ?? 0) + "min").textStyle(fontSize: FontSize.body)
                }
                Spacer()
                VStack(alignment: .leading){
                    Text("Release Date")
                        .textStyle(fontSize: FontSize.body)
                        .padding(.vertical, Spacing.extraSmall)
                    Text(viewModel.movieDetail?.releaseDate ?? "Loading..")
                        .textStyle(fontSize: FontSize.body)
                }
            }.padding(.vertical, Spacing.extraSmall)
            
            Text("Available in Languages")
                .textStyle(fontSize: FontSize.body)
                .padding(.vertical, Spacing.extraSmall)
            Text("English")
                .textStyle(fontSize: FontSize.body)
        }
    }
    
    var storySection: some View {
        VStack(alignment: .leading) {
            Text("Story")
                .textStyle(fontSize: FontSize.title)
                .padding(.vertical, Spacing.extraSmall)
                .bold()
            Text(viewModel.movieDetail?.overview ?? "Loading...")
                .textStyle(fontSize: FontSize.body)
                .fixedSize(horizontal: false, vertical: true)
               
        }
    }
    
    var castSection: some View {
        VStack(alignment: .leading) {
            Text("Cast")
                .textStyle(fontSize: FontSize.title)
                .padding(.vertical, Spacing.extraSmall)
                .bold()
            let rows: [GridItem] = [GridItem(.fixed(100))]
            ScrollView(.horizontal, showsIndicators: false){
                LazyHGrid(rows: rows) {
                    ForEach(viewModel.castList, id: \.id) { cast in
                       CastImage(cast: cast)
                    }
                }
            }
        }
    }
    
    var bookButton : some View {
        VStack{
            Button{
                print("Book Button tapped")
            } label:
            {
                Text("Book Tickets").textStyle(fontSize: FontSize.title)
                    .bold()
                    .padding(15)
                    .frame(width: 320)
            }
            .background(Color.accent)
            .cornerRadius(10)
        }.padding(8)
         .background(Color.cardBackground)
         .cornerRadius(10)
        
        
    }
}
   
