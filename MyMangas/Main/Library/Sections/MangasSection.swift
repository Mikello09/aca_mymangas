//
//  Untitled.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 17/7/25.
//

import SwiftUI

struct MangasSection: LibrarySectionProtocol {
    var type: LibrarySection
    var task: Task<[Manga], Error>
    
    @State var source: [Manga] = []
    @State var error: ListError? { didSet { if error != nil { showError = true } else { showError = false } }}
    @State var showError = false
    
    var body: some View {
        Section {
            if source.isEmpty {
                ProgressView()
                    .onAppear {
                        Task {
                            do {
                                source = try await task.value
                            } catch ListError.mangas(let message) {
                                error = .mangas(message)
                            } catch ListError.bestMangas(let message) {
                                error = .bestMangas(message)
                            }
                        }
                    }
            } else {
                if type == .allMangas {
                    ForEach(source, id: \.self) { manga in
                        ListMangaItemView(manga: manga)
                    }
                } else {
                    ScrollView(.horizontal) {
                        LazyHStack {
                            ForEach(source, id: \.self) { manga in
                                GridMangaItemView(manga: manga)
                                    .frame(maxWidth: 80)
                            }
                        }
                    }
                }
            }
        } header: {
            header(for: type)
        }
        .listRowBackground(Color.clear)
        .alert(type.title, isPresented: $showError) {
            Button(role: .cancel, action: {}) { Text("ok") }
        } message: {
            if let message = error?.message {
                Text(message)
            }
        }
    }
    
    
}
