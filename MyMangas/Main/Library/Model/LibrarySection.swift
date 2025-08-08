//
//  LibrarySection.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 27/6/25.
//

import SwiftUI

protocol LibrarySectionProtocol: View {
    var type: LibrarySection { get }
    var error: ListError? { get set }
    var showError: Bool { get set }
}

extension LibrarySectionProtocol {
    func header(for section: LibrarySection) -> some View {
        HStack {
            Text(section.title)
                .font(.title)
            Spacer()
            Button {
                section.navigate()
            } label: {
                Text("View all")
                    .font(.caption)
                    .fontWeight(.semibold)
            }

        }
    }
}

enum LibrarySection {
    case bestMangas
    case allMangas
    case authors
    case genres
    case demographics
    case themes
    
    var title: String {
        switch self {
        case .bestMangas: return NSLocalizedString("Best Mangas", comment: "")
        case .authors: return NSLocalizedString("Authors", comment: "")
        case .genres: return NSLocalizedString("Genres", comment: "")
        case .demographics: return NSLocalizedString("Demographics", comment: "")
        case .themes: return NSLocalizedString("Themes", comment: "")
        case .allMangas: return NSLocalizedString("All Mangas", comment: "")
        }
    }
    
    func getUrl(_ param: String? = nil) -> URL {
        switch self {
        case .bestMangas: return .bestMangas
        case .allMangas: return .allMangas
        case .authors:
            if let param {
                return .mangasByAuthor(param)
            } else {
                return .authors
            }
        case .genres:
            if let param {
                return .mangasByGenre(param)
            } else {
                return .genres
            }
        case .demographics:
            if let param {
                return .mangasByDemographics(param)
            } else {
                return .demographics
            }
        case .themes:
            if let param {
                return .mangasByTheme(param)
            } else {
                return .themes
            }
        }
    }
    
    @MainActor
    func navigate() {
        switch self {
        case .bestMangas: NavigationManager.shared.libraryNavigation.append(MangaDestination.list(sectionDetail: SectionDetail(section: .bestMangas, url: .bestMangas)))
        case .allMangas: NavigationManager.shared.libraryNavigation.append(MangaDestination.list(sectionDetail: SectionDetail(section: .allMangas, url: .allMangas)))
        case .authors: NavigationManager.shared.libraryNavigation.append(MangaDestination.tag(.authors))
        case .genres: NavigationManager.shared.libraryNavigation.append(MangaDestination.tag(.genres))
        case .demographics: NavigationManager.shared.libraryNavigation.append(MangaDestination.tag(.demographics))
        case .themes: NavigationManager.shared.libraryNavigation.append(MangaDestination.tag(.themes))
        }
    }
}

struct SectionDetail: Equatable, Hashable {
    let section: LibrarySection
    let url: URL
    let title: String
    
    init(section: LibrarySection, url: URL, title: String) {
        self.section = section
        self.url = url
        self.title = title
    }
    
    init(section: LibrarySection, url: URL) {
        self.section = section
        self.url = url
        self.title = section.title
    }
}

