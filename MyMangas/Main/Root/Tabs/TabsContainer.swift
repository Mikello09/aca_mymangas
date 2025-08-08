//
//  RootTabs.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//

import SwiftUI
import SwiftData

struct TabsContainer: View {
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.modelContext) private var modelContext
    @Environment(NavigationManager.self) private var navigationManager
    
    @Query private var users: [User]
    
    @State var selectedTab: MangaTab = .library
    
    @State var mangaToShow: Manga?
    @State var errorMessage = ""
    
    let array = [1,2,3,4,5]
    
    
    
    var body: some View {
        @Bindable var navigation = NavigationManager.shared
        
        TabView(selection: $selectedTab) {
            // MARK: LIBRARY
            Tab(value: MangaTab.library) {
                NavigationStack(path: $navigation.libraryNavigation) {
                    LibraryView()
                        .navigationDestination(for: MangaDestination.self) { destination in
                            navigationManager.navigationDestinations(destination)
                        }
                }
            } label: {
                Label("Library", systemImage: "books.vertical.fill")
            }
            // MARK: MY COLLECTION
            Tab(value: MangaTab.myCollection) {
                if let _ = users.first {
                    NavigationStack(path: $navigation.myCollectionNavigation) {
                        MyCollectionView(with: modelContext.container)
                    }
                } else {
                    LoginView(with: modelContext.container)
                }
            } label: {
                Label("My Collection", systemImage: "person.and.background.striped.horizontal")
            }
            // MARK: SEARCH
            Tab(value: MangaTab.search) {
                NavigationStack(path: $navigation.searchNavigation) {
                    SearchView()
                }
            } label: {
                Label("Search", systemImage: "magnifyingglass")
            }
        }
        .modifier(ErrorAlert(message: $errorMessage))
        .tabViewStyle(.sidebarAdaptable)
        .onOpenURL { url in
            Task {
                let mangaID = url.lastPathComponent
                do {
                    mangaToShow = try await UserRepository(modelContainer: modelContext.container).getManga(by: mangaID)
                } catch {
                    errorMessage = error.localizedDescription
                }
            }
        }
        .sheet(item: $mangaToShow) { manga in
            MangaDetail(manga: manga, with: modelContext.container)
        }
    }
}

#Preview {
    TabsContainer(selectedTab: .library)
}
