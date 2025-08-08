//
//  GridMangaView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/6/25.
//

import SwiftUI
import SwiftData

struct GridMangaItemView: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @State var imageViewModel = ImageViewModel()
    var manga: Manga
    @State var showDetails = false
    
    var body: some View {
        Button {
            showDetails = true
        } label: {
            VStack {
                ZStack(alignment: .topTrailing) {
                    if let mangaImage = imageViewModel.image {
                        GeometryReader { proxy in
                            Image(uiImage: mangaImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: proxy.size.width ,height: 120)
                                .clipped()
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        
                    } else {
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .foregroundStyle(Color.gray)
                            .padding()
                            .onAppear {
                                if let mangaPictureURL = manga.mainPicture {
                                    Task { await imageViewModel.getImage(for: mangaPictureURL) }
                                }
                            }
                    }
                    if let score = manga.score {
                        Label {
                            Text(score.scoreConvertion)
                                .font(.footnote)
                        } icon: {
                            Image(systemName: "star")
                                .font(.footnote)
                        }
                        .padding(4)
                        .background(RoundedRectangle(cornerRadius: 12).fill(Color.yellow))
                        .padding(4)
                        
                    }
                }
                .frame(height: 120)
                Text(manga.title ?? manga.titleEnglish ?? manga.titleJapanese ?? "-")
                    .font(.callout)
                    .lineLimit(2)
                    .foregroundStyle(Color.text)
                    .multilineTextAlignment(.leading)
                    .frame(height: 44, alignment: .top)
                
            }
            .frame(maxWidth: .infinity)
        }
        .sheet(isPresented: $showDetails) {
            MangaDetail(manga: manga, with: modelContext.container)
        }
    }
}
