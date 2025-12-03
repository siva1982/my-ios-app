import SwiftUI

struct ContentView: View {
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var isLoginSuccessful: Bool = false
    @State private var errorMessage: String?

    var body: some View {
        VStack {
            Text("Login")
                .font(.largeTitle)
                .padding()

            TextField("Username", text: $username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            }

            Button(action: {
                login()
            }) {
                Text("Login")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .padding()

            if isLoginSuccessful {
                Text("Login Successful!")
                    .foregroundColor(.green)
                    .padding()
            }
        }
        .padding()
    }

    private func login() {
        // Placeholder for login logic
        if username.isEmpty || password.isEmpty {
            errorMessage = "Username and password cannot be empty."
            isLoginSuccessful = false
        } else {
            // Simulate a successful login
            errorMessage = nil
            isLoginSuccessful = true
        }
    }
}