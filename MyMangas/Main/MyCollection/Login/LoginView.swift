//
//  LoginView.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 24/7/25.
//

import SwiftUI
import SwiftData


struct LoginView: View {
    
    @State var viewModel: LoginViewModel
    
    @State var type: UserType = .old
    
    @State var email = ""
    @State var pasword = ""
    
    
    init(with container: ModelContainer) {
        _viewModel = State(wrappedValue: LoginViewModel(with: UserRepository(modelContainer: container)))
    }
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Spacer()
                Picker("", selection: $type) {
                    Text("Old user")
                        .tag(UserType.old)
                    Text("New user")
                        .tag(UserType.new)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 24)
                Form {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                    SecureField("Password", text: $pasword)
                    Button {
                        Task {
                            switch type {
                            case .new: await viewModel.createUser(email: email, password: pasword)
                            case .old: await viewModel.login(email: email, password: pasword)
                            }
                        }
                    } label: {
                        switch type {
                        case .new:
                            Text("Create user")
                        case .old:
                            Text("Login")
                        }
                    }
                }
                .frame(maxHeight: 200)
                .background(RoundedRectangle(cornerRadius: 8).fill(Color.background))
                .padding(.horizontal)
                .scrollContentBackground(.hidden)
                .scrollDisabled(true)
                HStack {
                    Text(viewModel.validationError?.title ?? "")
                        .font(.callout)
                        .foregroundStyle(.red)
                    Spacer()
                }
                .opacity(viewModel.validationError == nil ? 0 : 1)
                .padding(.horizontal)
                .padding(.horizontal)
                Spacer()
            }
        }
        .modifier(ErrorAlert(message: $viewModel.errorMessage))
    }
}
