//
//  FiltersView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 16/7/25.
//

import SwiftUI

enum FilterShowState {
    case collapsed
    case expanded
}

struct FiltersView: View {
    
    @Environment(LibraryViewModel.self) var libraryViewModel
    var safeArea: EdgeInsets
    
    @Binding var state: FilterShowState
    
    @State var title = ""
    @State var authorFirstName = ""
    @State var authorLastName = ""
    @State var genres: [String] = []
    @State var demographics: [String] = []
    @State var themes: [String] = []
    
    @State var error = false
    @State var errorMessage = "" { didSet { if !errorMessage.isEmpty { error = true } } }
    
    var onSearch: (_ title: String,
                   _ authorFirstName: String,
                   _ authorLastName: String,
                   _ genres: [String],
                   _ demographics: [String],
                   _ themes: [String]) -> Void
    
    var body: some View {
        @Bindable var bindableLibraryViewModel = libraryViewModel
        VStack(alignment: .leading) {
            switch state {
            case .collapsed:
                HStack {
                    Text("Filters")
                        .font(.headline)
                    Spacer()
                    toggleStateButton
                }
            case .expanded:
                Group {
                    Text("Title")
                        .font(.headline)
                    TextField("Title", text: $title)
                        .textFieldStyle(.roundedBorder)
                        .frame(height: 48)
                }
                Group {
                    Text("Author")
                        .font(.headline)
                    TextField("First name", text: $authorFirstName)
                        .textFieldStyle(.roundedBorder)
                        .frame(height: 48)
                    TextField("Last name", text: $authorLastName)
                        .textFieldStyle(.roundedBorder)
                        .frame(height: 48)
                }
                Group {
                    Text("Genres")
                        .font(.headline)
                    if bindableLibraryViewModel.genres.isEmpty {
                        ProgressView()
                            .onAppear {
                                Task {
                                    do {
                                        _ = try await libraryViewModel.loadGenres().value
                                    } catch {
                                        errorMessage = error.localizedDescription
                                    }
                                }
                            }
                    } else {
                        SelectableMenu(title: NSLocalizedString("Select genres", comment: ""), source: $bindableLibraryViewModel.genres, selectedItems: $genres)
                    }
                }
                Group {
                    Text("Demographics")
                        .font(.headline)
                    if libraryViewModel.demographics.isEmpty {
                        ProgressView()
                            .onAppear {
                                Task {
                                    do {
                                        _ = try await libraryViewModel.loadDemographics().value
                                    } catch {
                                        errorMessage = error.localizedDescription
                                    }
                                }
                            }
                    } else {
                        SelectableMenu(title: NSLocalizedString("Select demographics", comment: ""), source: $bindableLibraryViewModel.demographics, selectedItems: $demographics)
                    }
                }
                Group {
                    Text("Themes")
                        .font(.headline)
                    if libraryViewModel.themes.isEmpty {
                        ProgressView()
                            .onAppear {
                                Task {
                                    do {
                                        _ = try await libraryViewModel.loadThemes().value
                                    } catch {
                                        errorMessage = error.localizedDescription
                                    }
                                }
                            }
                    } else {
                        SelectableMenu(title: NSLocalizedString("Select themes", comment: ""), source: $bindableLibraryViewModel.themes, selectedItems: $themes)
                    }
                }
                Group {
                    HStack {
                        Button {
                            onSearch(title, authorFirstName, authorLastName, genres, demographics, themes)
                        } label: {
                            Text("Search")
                        }
                        .buttonStyle(.bordered)
                        Spacer()
                        toggleStateButton
                    }
                }
                .padding(.top, 32)
            }
        }
        .padding(.top, safeArea.top)
        .padding()
        .frame(maxWidth: .infinity)
        .background(RoundedRectangle(cornerRadius: 12).fill(Color.background).shadow(radius: 4))
    }
    
    private var toggleStateButton: some View {
        Button {
            withAnimation {
                if state == .collapsed { state = .expanded } else { state = .collapsed }
            }
        } label: {
            state == .collapsed ? Image(systemName: "chevron.down") : Image(systemName: "chevron.up")
        }
    }
}

#Preview {
    ZStack {
        Color.gray
        GeometryReader { proxy in
            VStack {
                FiltersView(safeArea: proxy.safeAreaInsets, state: .constant(.expanded)) { title, authorFirstName, authorLastName, genres, demographics, themes in
                    print("search")
                }
                .environment(LibraryViewModel(with: ListMangaRepository.preview))
                Spacer()
            }
            .ignoresSafeArea()
        }
    }
    
}
