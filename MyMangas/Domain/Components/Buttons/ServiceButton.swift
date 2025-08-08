//
//  ServiceButton.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 3/8/25.
//
import SwiftUI

struct ServiceButton: View {
    
    var title: String
    var action: () async throws -> Void
    
    @State var isWaiting = false
    @State var errorMessage = ""
    
    var body: some View {
        Button {
            Task {
                do {
                    isWaiting = true
                    try await action()
                    isWaiting = false
                } catch {
                    errorMessage = error.localizedDescription
                }
            }
        } label: {
            if isWaiting {
                ProgressView()
            } else {
                Text(title)
            }
        }
        .tint(.white)
        .buttonStyle(.bordered)
        .background(RoundedRectangle(cornerRadius: 8).fill(Color.blue))
        .padding()
        .modifier(ErrorAlert(message: $errorMessage))
    }
    
}

#Preview {
    ServiceButton(title: "Comprar") { }
}
