//
//  SelectableMenu.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 16/7/25.
//
import SwiftUI

struct SelectableMenu: View {
    
    var title: String
    @Binding var source: [String]
    
    @Binding var selectedItems: [String]
    
    var body: some View {
        HStack {
            Menu(title) {
                ForEach(source, id: \.self) { item in
                    Button(action: {
                        if selectedItems.contains(where: {$0 == item}) {
                            selectedItems.removeAll(where: {$0 == item})
                        } else {
                            selectedItems.append(item)
                        }
                    }) {
                        if selectedItems.contains(where: {$0 == item}) {
                            Label {
                                Text(item)
                            } icon: {
                                Image(systemName: "checkmark")
                            }
                        } else {
                            Text(item)
                        }
                        
                    }
                }
            }
            Text(selectedItems.joined(separator: ", "))
        }
    }
}
