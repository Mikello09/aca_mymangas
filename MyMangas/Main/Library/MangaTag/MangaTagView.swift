//
//  MangaTagView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 27/6/25.
//

import SwiftUI

struct MangaTagView: View {
    
    @Environment(LibraryViewModel.self) var viewModel
    var section: LibrarySection
    
    var body: some View {
        VStack {
            List {
                switch section {
                case .authors:
                    ForEach(viewModel.authors, id: \.self) { author in
                        NavigationLink(value: MangaDestination.list(sectionDetail: SectionDetail(section: .authors, url: URL.mangasByAuthor(author.id.uuidString), title: author.firstName + " " + author.lastName))) {
                            row(title: author.firstName + " " + author.lastName, detail: author.role)
                        }
                    }
                case .genres:
                    ForEach(viewModel.genres, id: \.self) { genre in
                        NavigationLink(value: MangaDestination.list(sectionDetail: SectionDetail(section: .genres, url: URL.mangasByGenre(genre), title: genre))) {
                            row(title: genre)
                        }
                    }
                case .demographics:
                    ForEach(viewModel.demographics, id: \.self) { demographic in
                        NavigationLink(value: MangaDestination.list(sectionDetail: SectionDetail(section: .demographics, url: URL.mangasByDemographics(demographic), title: demographic))) {
                            row(title: demographic)
                        }
                    }
                case .themes:
                    ForEach(viewModel.themes, id: \.self) { theme in
                        NavigationLink(value: MangaDestination.list(sectionDetail: SectionDetail(section: .themes, url: URL.mangasByTheme(theme), title: theme))) {
                            row(title: theme)
                        }
                    }
                default: EmptyView()
                }
            }
            .listRowBackground(Color.clear)
        }
        .navigationTitle(section.title)
        .navigationBarTitleDisplayMode(.large)
    }
    
    private func row(title: String, detail: String = "") -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.callout)
                .fontWeight(.semibold)
            if !detail.isEmpty {
                Text(detail)
                    .font(.caption)
            }
            
        }
    }
}
