//
//  ContentView.swift
//  AdvancedTechniquesLab
//
//  Created by Ethan Allgaier on 1/5/26.
//

import SwiftUI

enum loginState {
    case idle
    case loading
    case success(String)
    case failure(String)
}

struct ContentView: View {
    @State var state: loginState = .loading
    var body: some View {
        VStack {

        }
        .onAppear {
            loadData()
        }
    }
    @ViewBuilder// Allows multiple return types. Keeps the switch clean
        private func content() -> some View {
            switch state {
            case .idle:
                Text("Idle")
            case .loading:
                Text("Loading...")
            case .failure(let message):
                Text(message)
            case .success(let message):
                Text(message)
        }
    }
    func loadData() {
        state = .success("Data loaded successfully!")
    }
    
}



//MainView(Info)
struct MainView: View {
    @State  var username: String = ""
    @State  var password: String = ""
    @State  var state: loginState = .idle
    var body: some View {
        VStack {
            
            TextField("Enter Username", text: $username)
                .modifier(CustomView())
            SecureField("Enter Password", text: $password)
                .modifier(CustomView())
            content()
                .padding()
            
            Button("Login") {
                handleLogin()
            }
            .buttonStyle(CustomButton())
            
        }
        .padding()
    }
    
    func handleLogin () {
        //test
        if username.isEmpty {
            state = .failure("Please enter a username.")
            return
        }//test
        if password.isEmpty {
            state = .failure("Please enter a password.")
            return
        }
             state = .loading

        // Simulate a network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            // Show success after 2 seconds
            state = .success("Login successful! Welcome, \(username)")
        }
    }
    //MARK: - functions for testing lab
    
    func isUserNameValid(_ username: String) -> (isValid: Bool, message: String) {
        if username.isEmpty {
            return (false, "Need a username")
        }
        return (true, "username is valid")
    }
    
    
    
    func passwordHasMinimumLength(_ password: String) -> Bool {
        password.count >= 3
    }

    func passwordHasMaximumLength(_ password: String) -> Bool {
        password.count <= 10
    }

    func passwordHasCapitalLetter(_ password: String) -> Bool {
        password.contains(where: { $0.isUppercase })
    }

    func passwordHasSpecialCharacter(_ password: String) -> Bool {
        password.contains(where: { "@!#$%^^&*(".contains($0) })
    }
    func passwordisEmpty(_ password: String) -> Bool {
        password.isEmpty
    }
    func passwordHasNoSpaces(_ password: String) -> Bool {
        !password.contains(" ")
    }
    func passwordHasNoNumbers(_ password: String) -> Bool {
        !password.contains(where: { $0.isNumber })
    }
    
    
    
    
    @ViewBuilder// Allows multiple return types. Keeps the switch clean
    private func content() -> some View {
        switch state {
        case .idle:
            Text("Idle")
            case .loading:
                Text("Loading...")
            case .failure(let message):
                Text(message)
            case .success(let message):
                Text(message)
        }
    }
    
}



//Custom frames
struct CustomView: ViewModifier {
    func body(content: Content) -> some View {
        content
            .foregroundColor(.blue)
            .padding()
            .frame(width: 350, height: 70)
            .shadow(radius: 10)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)
            
    }
}



//Custom Button
struct CustomButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(width: 350, height: 70)
            .shadow(radius: 10)
            .background(
                configuration.isPressed
                ? Color.blue.opacity(0.5)
                : Color.blue.opacity(1)
            )
            .scaleEffect(configuration.isPressed ? 1.5 : 1)
            .cornerRadius(12)
            .padding()
        
        
        
    }
}






#Preview {
    MainView()
}
