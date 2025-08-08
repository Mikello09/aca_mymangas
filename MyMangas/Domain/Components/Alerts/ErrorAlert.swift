//
//  ErrorAlert.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/7/25.
//

import SwiftUI

struct ErrorAlert: ViewModifier {
    
    @Binding var message: String
    @State var showError = false
    
    func body(content: Content) -> some View {
        content
            .alert(message, isPresented: $showError) {
                Button("ok") { message = "" }
            }
            .onChange(of: message) { _, newValue in
                showError = !newValue.isEmpty
            }
    }
}
