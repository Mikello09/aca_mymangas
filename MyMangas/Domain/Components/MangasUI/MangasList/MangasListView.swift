//
//  MangasList.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 28/6/25.
//

import SwiftUI

enum MangasListShowMode {
    case list
    case grid
    
    var title: String {
        switch self {
        case .list: return NSLocalizedString("List", comment: "")
        case .grid: return NSLocalizedString("Grid", comment: "")
        }
    }
}

struct MangasListView: View {
    
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.modelContext) private var modelContext
    
    @State var viewModel: MangasListProtocol
    var title: String
    
    @State var showMode: MangasListShowMode = .list
    
    
    
    var body: some View {
        VStack {
            if viewModel.items.isEmpty {
                if viewModel.fetchDone {
                    Spacer()
                    Text("no results")
                    Spacer()
                } else {
                    ProgressView()
                        .onAppear { Task { await viewModel.load() } }
                }
            } else {
                HStack {
                    Spacer()
                    Picker("Show mode", selection: $showMode) {
                        Text(MangasListShowMode.list.title).tag(MangasListShowMode.list)
                        Text(MangasListShowMode.grid.title).tag(MangasListShowMode.grid)
                    }
                    .padding(.horizontal)
                }
                ScrollView {
                    switch showMode {
                    case .list:
                        LazyVStack {
                            ForEach(viewModel.items, id: \.id) { manga in
                                ListMangaItemView(manga: manga)
                            }
                            if viewModel.shouldAskForMore() {
                                ProgressView()
                                    .onAppear { Task { await viewModel.load()} }
                            }
                        }
                        .padding()
                    case .grid:
                        var columns: [GridItem] {
                            let columnCount = horizontalSizeClass == .regular ? 5 : 3
                            return Array(repeating: GridItem(.flexible()), count: columnCount)
                        }
                        LazyVGrid(columns: columns) {
                            ForEach(viewModel.items, id: \.id) { manga in
                                GridMangaItemView(manga: manga)
                                    .frame(maxWidth: .infinity)
                            }
                            if viewModel.shouldAskForMore() {
                                ProgressView()
                                    .onAppear { Task { await viewModel.load()} }
                            }
                        }
                        .padding()
                    }
                }
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.large)
        .modifier(ErrorAlert(message: $viewModel.errorMessage))
    }
}
