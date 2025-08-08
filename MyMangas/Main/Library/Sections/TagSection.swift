//
//  TagSection.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 17/7/25.
//

import SwiftUI

struct TagSection: LibrarySectionProtocol {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    var type: LibrarySection
    var task: Task<[String], Error>
    
    @State var source: [String] = []
    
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
                            } catch ListError.genres(let message) {
                                error = .genres(message)
                            } catch ListError.demographics(let message) {
                                error = .demographics(message)
                            } catch ListError.themes(let message) {
                                error = .themes(message)
                            }
                        }
                    }
            } else {
                if type == .genres || type == .themes {
                    var columns: [GridItem] {
                        let columnCount = horizontalSizeClass == .regular ? 5 : 3
                        return Array(repeating: GridItem(.flexible()), count: columnCount)
                    }
                    ScrollView {
                        LazyVGrid(columns: columns) {
                            ForEach(source.prefix(horizontalSizeClass == .regular ? 10 : 6), id: \.self) { item in
                                Button { NavigationManager.shared.libraryNavigation.append(MangaDestination.list(sectionDetail: SectionDetail(section: type, url: type.getUrl(item), title: item)))
                                } label: {
                                    VStack {
                                        Text(item)
                                            .font(.callout)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(Color.text)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 64)
                                    .padding(4)
                                    .overlay(RoundedRectangle(cornerRadius: 12) .stroke(Color.gray, lineWidth: 3))
                                }
                            }
                        }
                    }
                    EmptyView()
                } else { // DEMOGRAPHICS
                    ForEach(source.prefix(4), id: \.self) { item in
                        NavigationLink(value: MangaDestination.list(sectionDetail: SectionDetail(section: type, url: type.getUrl(item), title: item))) {
                            VStack {
                                Text(item)
                                    .font(.callout)
                                    .fontWeight(.semibold)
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
