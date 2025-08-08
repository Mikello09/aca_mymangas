//
//  LoginViewModel.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 24/7/25.
//

import SwiftUI

@Observable
final class LoginViewModel {
    
    var repository: UserRepository
    
    init(with repository: UserRepository) {
        self.repository = repository
    }
    
    var validationError: LoginValidationError?
    var errorMessage = ""
    
    @MainActor
    func createUser(email: String, password: String) async {
        if validate(email: email, password: password) {
            do {
                try await repository.createUser(email: email, password: password)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
    
    @MainActor
    func login(email: String, password: String) async {
        if validate(email: email, password: password) {
            do {
                try await repository.login(email: email, password: password)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
    
}
// MARK: VALIDATIONS
extension LoginViewModel {
    private func validate(email: String, password: String) -> Bool {
        if !validateEmail(email) {
            validationError = .email
            return false
        }
        if !validatePassword(password) {
            validationError = .password
            return false
        }
        validationError = nil
        return true
    }
    
    private func validateEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return email.range(of: emailRegex, options: .regularExpression, range: nil, locale: nil) != nil
    }
    
    private func validatePassword(_ password: String) -> Bool {
        return password.count >= 8
    }
}
