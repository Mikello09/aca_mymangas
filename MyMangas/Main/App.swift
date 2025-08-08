//
//  MyMangasApp.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 9/6/25.
//

import SwiftUI
import SwiftData

@main
struct MainApp: App {
    
    @State var libraryViewModel = LibraryViewModel()
    @State var navigationManger = NavigationManager()
    
    var modelContainer: ModelContainer = {
        let schema = Schema([
            User.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            TabsContainer()
                .environment(libraryViewModel)
                .environment(navigationManger)
        }
        .modelContainer(modelContainer)
    }
}
