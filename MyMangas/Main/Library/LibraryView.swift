//
//  LibraryView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//

import SwiftUI

struct LibraryView: View {
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(LibraryViewModel.self) private var viewModel
    @Environment(NavigationManager.self) private var navigationManager
    
    var body: some View {
        ZStack {
            VStack {
                List {
                    // MARK: BEST MANGAS
                    MangasSection(type: .bestMangas, task: viewModel.loadMangas(type: .bestMangas))
                    // MARK: AUTHORS
                    AuthorsSection(task: viewModel.loadAuthors())
                    // MARK: GENRES
                    TagSection(type: .genres, task: viewModel.loadGenres())
                    // MARK: DEMOGRAPHICS
                    TagSection(type: .demographics, task: viewModel.loadDemographics())
                    // MARK: THEMES
                    TagSection(type: .themes, task: viewModel.loadThemes())
                    // MARK: ALL MANGAS
                    MangasSection(type: .allMangas, task: viewModel.loadMangas(type: .allMangas))
                }
            }
        }
        .navigationTitle("Library")
    }
}

#Preview {
    NavigationStack {
        LibraryView()
            .environment(LibraryViewModel(with: ListMangaRepository.preview))
    }
    
}
