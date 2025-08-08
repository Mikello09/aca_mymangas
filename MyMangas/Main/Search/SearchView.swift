//
//  SearchView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//

import SwiftUI

struct SearchView: View {
    
    @State var viewModel = SearchViewModel(.search)
    
    @State var state: FilterShowState = .expanded
    
    var body: some View {
        ZStack {
            GeometryReader { proxy in
                VStack {
                    FiltersView(safeArea: proxy.safeAreaInsets, state: $state) { title, authorFirstName, authorLastName, genres, demographics, themes in
                            viewModel.setSearchParams(title: title,
                                                      authorFirstName: authorFirstName,
                                                      authorLastName: authorLastName,
                                                      genres: genres,
                                                      demographics: demographics,
                                                      themes: themes)
                            viewModel.items = []
                            withAnimation { state = .collapsed }
                    }
                    MangasListView(viewModel: viewModel, title: NSLocalizedString("Search", comment: ""))
                        .padding(.horizontal)
                    Spacer()
                }
                .ignoresSafeArea(.all, edges: .top)
            }
        }
    }
}
