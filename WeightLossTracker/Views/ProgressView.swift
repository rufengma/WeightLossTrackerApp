import SwiftUI

struct ProgressView: View {
    @EnvironmentObject var dataManager: DataManager
    
    var sortedWeightLogs: [WeightLog] {
        dataManager.weightLogs.sorted { $0.date < $1.date }
    }
    
    var weightChange: Double? {
        guard sortedWeightLogs.count >= 2 else { return nil }
        let firstWeight = sortedWeightLogs.first?.weight ?? 0
        let lastWeight = sortedWeightLogs.last?.weight ?? 0
        return firstWeight - lastWeight
    }
    
    var averageCaloriesPerDay: Int {
        guard !dataManager.foodLogs.isEmpty else { return 0 }
        let totalCalories = dataManager.foodLogs.reduce(0) { $0 + $1.calories }
        let uniqueDates = Set(dataManager.foodLogs.map { Calendar.current.startOfDay(for: $0.date) }).count
        return uniqueDates > 0 ? totalCalories / uniqueDates : 0
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 16) {
                        // Progress Summary
                        VStack(spacing: 12) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Weight Lost")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    if let change = weightChange, change > 0 {
                                        Text(String(format: "%.1f", change))
                                            .font(.title2)
                                            .fontWeight(.bold)
                                            .foregroundColor(.green)
                                    } else {
                                        Text("No progress yet")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }
                                }
                                Spacer()
                                if let change = weightChange, change > 0 {
                                    Image(systemName: "arrow.down")
                                        .font(.title)
                                        .foregroundColor(.green)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Avg Daily Calories")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text("\(averageCaloriesPerDay)")
                                        .font(.title2)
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
                        }
                        
                        // Weight Chart
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Weight History")
                                .font(.headline)
                            
                            if sortedWeightLogs.isEmpty {
                                Text("No weight data available")
                                    .foregroundColor(.gray)
                                    .frame(maxWidth: .infinity, alignment: .center)
                                    .padding()
                            } else {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(alignment: .bottom, spacing: 8) {
                                        let minWeight = sortedWeightLogs.map { $0.weight }.min() ?? 0
                                        let maxWeight = sortedWeightLogs.map { $0.weight }.max() ?? 100
                                        let range = maxWeight - minWeight + 5
                                        
                                        ForEach(sortedWeightLogs) { log in
                                            VStack(spacing: 4) {
                                                RoundedRectangle(cornerRadius: 4)
                                                    .fill(Color.blue)
                                                    .frame(width: 30, height: CGFloat((log.weight - minWeight) / range * 150))
                                                
                                                Text(String(format: "%.0f", log.weight))
                                                    .font(.caption2)
                                                    .lineLimit(1)
                                            }
                                        }
                                    }
                                    .frame(height: 180)
                                    .padding()
                                }
                                .background(Color.white)
                                .cornerRadius(12)
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        
                        // Statistics
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Statistics")
                                .font(.headline)
                            
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Total Logs")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text("\(dataManager.foodLogs.count)")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                }
                                
                                Spacer()
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Weight Entries")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text("\(dataManager.weightLogs.count)")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                }
                                
                                Spacer()
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Total Calories")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Text("\(dataManager.foodLogs.reduce(0) { $0 + $1.calories })")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                        }
                        
                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle("Progress")
        }
    }
}

#Preview {
    ProgressView()
        .environmentObject(DataManager())
}
