//
//  MyCollectionView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 10/6/25.
//

import SwiftUI
import SwiftData

//enum MyCollectionSections: Hashable {
//    case reading([Manga])
//    case completed([Manga])
//    case pending([Manga])
//}

enum MyCollectionSections: Hashable {
    case reading
    case completed
    case pending
}

struct MyCollectionView: View {
    
    @Query private var users: [User]
    @Environment(\.modelContext) private var context
    
    @State var viewModel: MyCollectionViewModel
    
    @State var errorMessage = ""
    
    init(with container: ModelContainer) {
        _viewModel = State(wrappedValue: MyCollectionViewModel(with: UserRepository(modelContainer: container)))
    }
    
    var body: some View {
        VStack {
            if viewModel.fetchDone {
                if let user = users.first, !user.collection.isEmpty {
                    Picker("", selection: $viewModel.section) {
                        Text("Reading")
                            .tag(MyCollectionSections.reading)
                        Text("Pending")
                            .tag(MyCollectionSections.pending)
                        Text("Completed")
                            .tag(MyCollectionSections.completed)
                        
                    }
                    .pickerStyle(.segmented)
                    .padding()
                    .onChange(of: viewModel.section) { oldValue, newValue in
                        Task { await viewModel.load() }
                    }
                    
                    MangasListView(viewModel: viewModel, title: user.email)
                    
                } else {
                    Text("Empty collection. Go to library or search to start buying mangas 📚")
                }
            } else {
                ProgressView()
                    .onAppear {
                        Task {
                            do {
                                if let user = users.first {
                                    try await UserRepository(modelContainer: context.container).renewToken()
                                    try await viewModel.getCollection()
                                    viewModel.collection = user.collection
                                }
                                
                            } catch {
                                errorMessage = error.localizedDescription
                            }
                        }
                    }
            }
            
        }
        .onChange(of: users.first?.collection, { _, newCollection in
            if let collection = newCollection {
                viewModel.collection = collection
            }
        })
        .modifier(ErrorAlert(message: $errorMessage))
        .navigationTitle(users.first?.email ?? "My collection")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    if let user = users.first {
                        context.delete(user)
                        do {
                            try context.save()
                            UserDefaults(suiteName: "group.com.mymangas.www")?.removeObject(forKey: "user")
                        } catch {
                            errorMessage = error.localizedDescription
                        }
                    }
                } label: {
                    Text("Log out")
                        .font(.callout)
                }

            }
        }
    }
}
