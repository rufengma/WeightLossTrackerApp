import Foundation

class AuthManager: ObservableObject {
    @Published var isLoggedIn = false
    @Published var currentUser: User?
    @Published var errorMessage = ""
    
    private let userDefaultsKey = "currentUser"
    
    init() {
        loadUser()
    }
    
    func login(username: String, password: String) -> Bool {
        // Simple validation - in production, use proper authentication
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "Username and password are required"
            return false
        }
        
        guard username.count >= 3, password.count >= 6 else {
            errorMessage = "Username must be 3+ characters, password 6+ characters"
            return false
        }
        
        let user = User(id: UUID().uuidString, username: username, email: "\(username)@weighttracker.local")
        currentUser = user
        isLoggedIn = true
        saveUser(user)
        errorMessage = ""
        return true
    }
    
    func signup(username: String, password: String, confirmPassword: String) -> Bool {
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "All fields are required"
            return false
        }
        
        guard password == confirmPassword else {
            errorMessage = "Passwords do not match"
            return false
        }
        
        return login(username: username, password: password)
    }
    
    func logout() {
        isLoggedIn = false
        currentUser = nil
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
    
    private func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    private func loadUser() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let user = try? JSONDecoder().decode(User.self, from: data) {
            currentUser = user
            isLoggedIn = true
        }
    }
}
