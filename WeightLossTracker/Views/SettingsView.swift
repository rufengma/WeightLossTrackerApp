import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var authManager: AuthManager
    @EnvironmentObject var dataManager: DataManager
    @State private var showLogoutConfirmation = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 16) {
                        // Profile Section
                        VStack(spacing: 12) {
                            HStack(spacing: 12) {
                                Image(systemName: "person.fill")
                                    .font(.system(size: 30))
                                    .foregroundColor(.blue)
                                    .frame(width: 50, height: 50)
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(8)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(authManager.currentUser?.username ?? "User")
                                        .font(.headline)
                                    Text(authManager.currentUser?.email ?? "")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                
                                Spacer()
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        
                        // App Info Section
                        VStack(alignment: .leading, spacing: 12) {
                            Text("About")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            VStack(spacing: 0) {
                                HStack {
                                    Text("App Version")
                                        .font(.body)
                                    Spacer()
                                    Text("1.0.0")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                                
                                Divider()
                                    .padding(.horizontal)
                                
                                HStack {
                                    Text("Build")
                                        .font(.body)
                                    Spacer()
                                    Text("001")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                            }
                            .cornerRadius(12)
                        }
                        
                        // Data Statistics
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Data")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            VStack(spacing: 0) {
                                HStack {
                                    Text("Food Logs")
                                        .font(.body)
                                    Spacer()
                                    Text("\(dataManager.foodLogs.count)")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                                
                                Divider()
                                    .padding(.horizontal)
                                
                                HStack {
                                    Text("Weight Logs")
                                        .font(.body)
                                    Spacer()
                                    Text("\(dataManager.weightLogs.count)")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white)
                            }
                            .cornerRadius(12)
                        }
                        
                        // Logout Section
                        VStack(spacing: 12) {
                            Button(action: { showLogoutConfirmation = true }) {
                                HStack {
                                    Image(systemName: "arrow.left.circle")
                                    Text("Logout")
                                        .fontWeight(.semibold)
                                    Spacer()
                                }
                                .foregroundColor(.red)
                                .padding()
                                .background(Color.red.opacity(0.1))
                                .cornerRadius(12)
                            }
                        }
                        
                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle("Settings")
            .alert("Confirm Logout", isPresented: $showLogoutConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("Logout", role: .destructive) {
                    authManager.logout()
                }
            } message: {
                Text("Are you sure you want to logout?")
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(AuthManager())
        .environmentObject(DataManager())
}
