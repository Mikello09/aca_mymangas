//
//  MangaDetail.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 15/7/25.
//

import SwiftUI
import SwiftData

struct MangaDetail: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @Query private var users: [User]
    @Environment(\.modelContext) private var context
    @State var viewModel: MangaDetailViewModel
    
    var manga: Manga
    @State var imageViewModel = ImageViewModel()
    
    init(manga: Manga, with container: ModelContainer) {
        self.manga = manga
        _viewModel = State(wrappedValue: MangaDetailViewModel(with: UserRepository(modelContainer: container)))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                // MARK: GENERAL INFO
                VStack(spacing: 0) {
                    VStack(spacing: 0) {
                        ZStack {
                            if let mangaImage = imageViewModel.image {
                                Image(uiImage: mangaImage)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(maxHeight: 300)
                                    .padding()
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
                            if let score = manga.score {
                                VStack {
                                    HStack {
                                        HStack {
                                            Image(systemName: "star")
                                                .font(.callout)
                                                .foregroundStyle(Color.yellow)
                                            Text(score.scoreConvertion)
                                                .font(.callout)
                                                .fontWeight(.semibold)
                                                .foregroundStyle(Color.yellow)
                                        }
                                        .padding()
                                        .background(RoundedRectangle(cornerRadius: 8).fill(Color.element).shadow(radius: 4))
                                        
                                        Spacer()
                                    }
                                    .padding()
                                    Spacer()
                                }
                            }
                        }
                        if let title = manga.title ?? manga.titleEnglish ?? manga.titleJapanese {
                            Text(title)
                                .font(.largeTitle)
                            if let authors = manga.authors {
                                Text("(\(authors.compactMap({"\($0.firstName)" + " " + "\($0.lastName)" }).joined(separator: ", ")))")
                                    .font(.callout)
                                    .multilineTextAlignment(.leading)
                            }
                        }
                        if let loggedUser = users.first, !loggedUser.hasManga(manga) {
                            ServiceButton(title: "Comprar", action: buyManga)
                        }
                    }
                    .padding()
                    .foregroundStyle(.white)
                    .background(Color.gray)
                    // MARK: SYNOPSIS
                    if let synopsis = manga.synopsis {
                        HStack {
                            Text("Synopsis")
                                .font(.subheadline)
                            Spacer()
                        }
                        Text(synopsis)
                            .font(.body)
                            .padding()
                    }
                    // MARK: BACKGROUND
                    if let background = manga.background {
                        HStack {
                            Text("Background")
                                .font(.headline)
                            Spacer()
                        }
                        .padding()
                        Text(background)
                            .font(.body)
                            .padding()
                    }
                    // MARK: VOLUMES
                    if let volumes = manga.volumes {
                        ZStack {
                            Color.background
                            VStack {
                                HStack {
                                    Text("Volumes")
                                        .font(.headline)
                                    Spacer()
                                }
                                .padding()
                                VStack(spacing: 4) {
                                    ForEach(1...volumes, id: \.self) { volume in
                                        HStack {
                                            Group {
                                                Text("Volume")
                                                Text("\(volume)")
                                            }
                                            .padding(.vertical)
                                            Spacer()
                                            if let user = users.first, user.hasManga(manga) {
                                                if !user.hasVolume(volume, of: manga) {
                                                    ServiceButton(title: "Comprar") {
                                                        try await buyVolume(volume)
                                                    }
                                                } else if !user.isReadingVolume(volume, of: manga) {
                                                    ServiceButton(title: "Leer") {
                                                        try await startReading(volume)
                                                    }
                                                } else {
                                                    Text("📚")
                                                }
                                            }
                                        }
                                        .padding(.horizontal)
                                        .background(RoundedRectangle(cornerRadius: 8).fill(Color.element))
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                    // MARK: TAGS
                    VStack {
                        HStack {
                            Text("Tags")
                                .font(.headline)
                            Spacer()
                        }
                        .padding()
                        TagDetail(manga: manga)
                            .foregroundStyle(.black)
                    }
                    // MARK: DELETE
                    if let user = users.first, user.hasManga(manga) {
                        ServiceButton(title: NSLocalizedString("Delete from collection", comment: ""), action: deleteManga)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title)
                    }

                }
            }
        }
    }
    
    private func buyManga() async throws {
        try await viewModel.buyManga(manga)
    }
    
    private func buyVolume(_ volume: Int) async throws {
        try await viewModel.buyVolume(volume, of: manga)
    }
    
    private func startReading(_ volume: Int) async throws {
        try await viewModel.startReading(volume, of: manga)
    }
    
    private func deleteManga() async throws {
        try await viewModel.deleteMangaFromCollection(manga)
    }
}

// MARK: TAG DETAIL
struct TagDetail: View {
    var manga: Manga
    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 0) {
                if let genres = manga.genres {
                    VStack(alignment: .leading) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Genres")
                                    .font(.headline)
                                ForEach(genres) { genre in
                                    Text(genre.genre)
                                }
                            }
                            .padding()
                            .background{ RoundedRectangle(cornerRadius: 8).fill(Color.red.opacity(0.5)) }
                            Spacer()
                        }
                        .padding()
                    }
                }
                if let demographics = manga.demographics {
                    VStack(alignment: .leading) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Demographics")
                                    .font(.headline)
                                ForEach(demographics) { demographic in
                                    Text(demographic.demographic)
                                }
                            }
                            .padding()
                            .background{ RoundedRectangle(cornerRadius: 8).fill(Color.red.opacity(0.5)) }
                            Spacer()
                        }
                        .padding()
                    }
                }
                if let themes = manga.themes {
                    VStack(alignment: .leading) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Themes")
                                    .font(.headline)
                                ForEach(themes) { theme in
                                    Text(theme.theme)
                                }
                            }
                            .padding()
                            .background{ RoundedRectangle(cornerRadius: 8).fill(Color.red.opacity(0.5)) }
                            Spacer()
                        }
                        .padding()
                    }
                }
            }
        }
    }
}
