import Foundation

class DataManager: ObservableObject {
    @Published var foodLogs: [FoodLog] = []
    @Published var weightLogs: [WeightLog] = []
    
    private let foodLogsKey = "foodLogs"
    private let weightLogsKey = "weightLogs"
    
    init() {
        loadData()
    }
    
    // MARK: - Food Logging
    
    func addFoodLog(_ foodLog: FoodLog) {
        foodLogs.append(foodLog)
        saveFoodLogs()
    }
    
    func deleteFoodLog(_ foodLog: FoodLog) {
        foodLogs.removeAll { $0.id == foodLog.id }
        saveFoodLogs()
    }
    
    // MARK: - Weight Logging
    
    func addWeightLog(_ weightLog: WeightLog) {
        weightLogs.append(weightLog)
        saveWeightLogs()
    }
    
    func deleteWeightLog(_ weightLog: WeightLog) {
        weightLogs.removeAll { $0.id == weightLog.id }
        saveWeightLogs()
    }
    
    // MARK: - Statistics
    
    func getTodaysFoodLogs() -> [FoodLog] {
        let today = Calendar.current.startOfDay(for: Date())
        return foodLogs.filter { Calendar.current.startOfDay(for: $0.date) == today }
    }
    
    func getTotalCaloriesToday() -> Int {
        return getTodaysFoodLogs().reduce(0) { $0 + $1.calories }
    }
    
    func getLatestWeight() -> Double? {
        return weightLogs.sorted { $0.date > $1.date }.first?.weight
    }
    
    // MARK: - Persistence
    
    private func saveFoodLogs() {
        if let encoded = try? JSONEncoder().encode(foodLogs) {
            UserDefaults.standard.set(encoded, forKey: foodLogsKey)
        }
    }
    
    private func loadFoodLogs() {
        if let data = UserDefaults.standard.data(forKey: foodLogsKey),
           let logs = try? JSONDecoder().decode([FoodLog].self, from: data) {
            foodLogs = logs
        }
    }
    
    private func saveWeightLogs() {
        if let encoded = try? JSONEncoder().encode(weightLogs) {
            UserDefaults.standard.set(encoded, forKey: weightLogsKey)
        }
    }
    
    private func loadWeightLogs() {
        if let data = UserDefaults.standard.data(forKey: weightLogsKey),
           let logs = try? JSONDecoder().decode([WeightLog].self, from: data) {
            weightLogs = logs
        }
    }
    
    private func loadData() {
        loadFoodLogs()
        loadWeightLogs()
    }
}
