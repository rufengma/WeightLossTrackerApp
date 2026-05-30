import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authManager: AuthManager
    @State private var username = ""
    @State private var password = ""
    @State private var isSigningUp = false
    @State private var confirmPassword = ""
    
    var body: some View {
        ZStack {
            Color(.systemGray6)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                
                // App Title
                VStack(spacing: 8) {
                    Image(systemName: "scalemass.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.blue)
                    
                    Text("Weight Loss Tracker")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Track Your Journey")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.bottom, 30)
                
                // Form
                VStack(spacing: 15) {
                    // Username Field
                    VStack(alignment: .leading) {
                        Text("Username")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        TextField("Enter username", text: $username)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(8)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                    }
                    
                    // Password Field
                    VStack(alignment: .leading) {
                        Text("Password")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        SecureField("Enter password", text: $password)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(8)
                    }
                    
                    // Confirm Password (only for signup)
                    if isSigningUp {
                        VStack(alignment: .leading) {
                            Text("Confirm Password")
                                .font(.caption)
                                .foregroundColor(.gray)
                            
                            SecureField("Confirm password", text: $confirmPassword)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(8)
                        }
                    }
                    
                    // Error Message
                    if !authManager.errorMessage.isEmpty {
                        Text(authManager.errorMessage)
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(8)
                    }
                    
                    // Action Button
                    Button(action: performLogin) {
                        Text(isSigningUp ? "Sign Up" : "Login")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                    .disabled(username.isEmpty || password.isEmpty)
                    
                    // Toggle Button
                    Button(action: {
                        isSigningUp.toggle()
                        authManager.errorMessage = ""
                        confirmPassword = ""
                    }) {
                        Text(isSigningUp ? "Already have an account? Login" : "Don't have an account? Sign Up")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .padding()
                
                Spacer()
            }
        }
    }
    
    private func performLogin() {
        if isSigningUp {
            authManager.signup(username: username, password: password, confirmPassword: confirmPassword)
        } else {
            authManager.login(username: username, password: password)
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthManager())
}
