import SwiftUI

struct HomeView: View {
    @EnvironmentObject var authManager: AuthManager
    @EnvironmentObject var dataManager: DataManager
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Welcome Section
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Welcome back!")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("@\(authManager.currentUser?.username ?? "User")")
                                .font(.body)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        
                        // Today's Stats
                        VStack(spacing: 12) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Today's Calories")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text("\(dataManager.getTotalCaloriesToday())")
                                        .font(.title)
                                        .fontWeight(.bold)
                                }
                                Spacer()
                                Text("kcal")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Current Weight")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text(String(format: "%.1f", dataManager.getLatestWeight() ?? 0))
                                        .font(.title)
                                        .fontWeight(.bold)
                                }
                                Spacer()
                                Text("kg")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                        }
                        
                        // Quick Actions
                        VStack(spacing: 8) {
                            Text("Quick Actions")
                                .font(.headline)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            NavigationLink(destination: FoodLoggingView()) {
                                HStack {
                                    Image(systemName: "fork.knife")
                                    Text("Log Food")
                                    Spacer()
                                }
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                            }
                            
                            NavigationLink(destination: WeightTrackingView()) {
                                HStack {
                                    Image(systemName: "scalemass")
                                    Text("Log Weight")
                                    Spacer()
                                }
                                .padding()
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        
                        // Recent Food Logs
                        if !dataManager.getTodaysFoodLogs().isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Today's Food Logs")
                                    .font(.headline)
                                
                                ForEach(dataManager.getTodaysFoodLogs()) { log in
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(log.foodName)
                                                .fontWeight(.semibold)
                                            Text("\(log.calories) kcal")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                        }
                                        Spacer()
                                        if let emotion = log.emotion {
                                            Text(emotion.displayName)
                                        }
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(8)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthManager())
        .environmentObject(DataManager())
}
