//
//  AuthorsSection.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 17/7/25.
//

import SwiftUI

struct AuthorsSection: LibrarySectionProtocol {
    
    var type: LibrarySection = .authors
    var task: Task<[MangaAuthor], Error>
    
    @State var source: [MangaAuthor] = []
    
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
                                } catch ListError.authors(let message) {
                                    error = .authors(message)
                                }
                            }
                        }
                } else {
                    ForEach(source.prefix(10), id: \.self) { author in
                        NavigationLink(value: MangaDestination.list(sectionDetail: SectionDetail(section: type,
                                                                                                 url: type.getUrl(author.id.uuidString),
                                                                                                 title: author.firstName + " " + author.lastName))) {
                            VStack(alignment: .leading) {
                                Text(author.firstName + " " + author.lastName)
                                    .font(.callout)
                                    .fontWeight(.semibold)
                                Text(author.role)
                                    .font(.caption)
                            }
                        }
                    }
                }
            } header: {
                header(for: .authors)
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
