//
//  ListMangaView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/6/25.
//

import SwiftUI
import SwiftData

struct ListMangaItemView: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @State var imageViewModel = ImageViewModel()
    var manga: Manga
    @State var showDetail = false
    
    var body: some View {
        Button {
            showDetail = true
        } label: {
            HStack {
                ZStack {
                    if let mangaImage = imageViewModel.image {
                        Image(uiImage: mangaImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 80, height: 120)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .clipped()
                    } else {
                        Image(systemName: "photo")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 80, height: 120)
                            .foregroundStyle(Color.gray)
                            .onAppear {
                                if let mangaPictureURL = manga.mainPicture {
                                    Task { await imageViewModel.getImage(for: mangaPictureURL) }
                                }
                            }
                    }
                }
                VStack(alignment: .leading) {
                    Text(manga.title ?? manga.titleEnglish ?? manga.titleJapanese ?? "-")
                        .font(.title2)
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(Color.text)
                    if let score = manga.score {
                        HStack {
                            Image(systemName: "star")
                                .font(.callout)
                                .foregroundStyle(Color.yellow)
                            Text(score.scoreConvertion)
                                .font(.callout)
                                .fontWeight(.semibold)
                                .foregroundStyle(Color.yellow)
                            Spacer()
                        }
                    }
                    Spacer()
                    if let authors = manga.authors?.compactMap({ $0.firstName + " " + $0.lastName }).joined(separator: ",") {
                        Text(authors)
                            .font(.caption)
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(Color.text)
                    }
                    if let genres = manga.genres?.compactMap({ $0.genre }).joined(separator: ",") {
                        Text(genres)
                            .font(.caption)
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(Color.text)
                    }
                }
                Spacer()
            }
        }
        .sheet(isPresented: $showDetail) {
            MangaDetail(manga: manga, with: modelContext.container)
        }
    }
}
