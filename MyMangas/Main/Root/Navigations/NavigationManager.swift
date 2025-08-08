//
//  NavigationRouter.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//

import SwiftUI

@Observable
@MainActor
final class NavigationManager {
    
    static let shared = NavigationManager()
    
    var libraryNavigation: NavigationPath = NavigationPath()
    var myCollectionNavigation: NavigationPath = NavigationPath()
    var searchNavigation: NavigationPath = NavigationPath()
    
}

enum MangaDestination: Equatable, Hashable {
    case list(sectionDetail: SectionDetail)
    case tag(LibrarySection)
}

extension NavigationManager {
    func navigationDestinations(_ destination: MangaDestination) -> some View {
        switch destination {
        case .list(let sectionDetail): AnyView(MangasListView(viewModel: MangasListDefaultViewModel(sectionDetail.url), title: sectionDetail.title))
        case .tag(let section): AnyView(MangaTagView(section: section))
        }
    }
}
