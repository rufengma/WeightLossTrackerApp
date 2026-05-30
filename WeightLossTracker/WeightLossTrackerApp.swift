import SwiftUI

@main
struct WeightLossTrackerApp: App {
    @StateObject var authManager = AuthManager()
    @StateObject var dataManager = DataManager()
    
    var body: some Scene {
        WindowGroup {
            if authManager.isLoggedIn {
                ContentView()
                    .environmentObject(authManager)
                    .environmentObject(dataManager)
            } else {
                LoginView()
                    .environmentObject(authManager)
            }
        }
    }
}
