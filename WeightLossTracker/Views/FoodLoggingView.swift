import SwiftUI

struct FoodLoggingView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var showAddFoodSheet = false
    @State private var selectedDate = Date()
    
    var filteredFoodLogs: [FoodLog] {
        let calendar = Calendar.current
        let selectedStartOfDay = calendar.startOfDay(for: selectedDate)
        let nextDay = calendar.date(byAdding: .day, value: 1, to: selectedStartOfDay) ?? Date()
        
        return dataManager.foodLogs.filter { log in
            log.date >= selectedStartOfDay && log.date < nextDay
        }
    }
    
    var totalCalories: Int {
        filteredFoodLogs.reduce(0) { $0 + $1.calories }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                VStack {
                    // Date Selector
                    DatePicker("Select Date", selection: $selectedDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .padding()
                    
                    // Calories Summary
                    VStack(spacing: 8) {
                        Text("Total Calories")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text("\(totalCalories)")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("kcal")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    // Food Logs List
                    if filteredFoodLogs.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "fork.knife")
                                .font(.system(size: 40))
                                .foregroundColor(.gray)
                            Text("No food logs yet")
                                .foregroundColor(.gray)
                            Text("Add your first food log to get started!")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding()
                    } else {
                        List {
                            ForEach(filteredFoodLogs) { log in
                                FoodLogRow(foodLog: log)
                            }
                            .onDelete { indexSet in
                                for index in indexSet {
                                    dataManager.deleteFoodLog(filteredFoodLogs[index])
                                }
                            }
                        }
                        .scrollContentBackground(.hidden)
                    }
                    
                    Spacer()
                }
            }
            .navigationTitle("Food Logging")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showAddFoodSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddFoodSheet) {
                AddFoodView(isPresented: $showAddFoodSheet, selectedDate: selectedDate)
                    .environmentObject(dataManager)
            }
        }
    }
}

struct FoodLogRow: View {
    let foodLog: FoodLog
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading) {
                    Text(foodLog.foodName)
                        .fontWeight(.semibold)
                    Text(foodLog.date.formatted(date: .omitted, time: .shortened))
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                Text("\(foodLog.calories) kcal")
                    .fontWeight(.semibold)
            }
            
            if let notes = foodLog.notes, !notes.isEmpty {
                Text(notes)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
            
            HStack(spacing: 12) {
                if foodLog.protein > 0 {
                    Label("\(String(format: "%.1f", foodLog.protein))g", systemImage: "flame.fill")
                        .font(.caption2)
                        .foregroundColor(.red)
                }
                
                if let emotion = foodLog.emotion {
                    Text(emotion.displayName)
                        .font(.caption)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

struct AddFoodView: View {
    @EnvironmentObject var dataManager: DataManager
    @Binding var isPresented: Bool
    @State private var foodName = ""
    @State private var calories = ""
    @State private var protein = ""
    @State private var carbs = ""
    @State private var fat = ""
    @State private var notes = ""
    @State private var selectedEmotion: Emotion? = nil
    @State private var selectedTime = Date()
    let selectedDate: Date
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 16) {
                        // Food Name
                        VStack(alignment: .leading) {
                            Text("Food Name")
                                .font(.caption)
                                .fontWeight(.semibold)
                            
                            TextField("e.g., Chicken, Rice, Salad", text: $foodName)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(8)
                        }
                        
                        // Calories
                        VStack(alignment: .leading) {
                            Text("Calories")
                                .font(.caption)
                                .fontWeight(.semibold)
                            
                            TextField("Enter calories", text: $calories)
                                .keyboardType(.numberPad)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(8)
                        }
                        
                        // Macros
                        VStack(spacing: 12) {
                            Text("Macros (optional)")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            HStack(spacing: 12) {
                                VStack(alignment: .leading) {
                                    Text("Protein (g)")
                                        .font(.caption2)
                                    TextField("0", text: $protein)
                                        .keyboardType(.decimalPad)
                                        .padding()
                                        .background(Color.white)
                                        .cornerRadius(6)
                                }
                                
                                VStack(alignment: .leading) {
                                    Text("Carbs (g)")
                                        .font(.caption2)
                                    TextField("0", text: $carbs)
                                        .keyboardType(.decimalPad)
                                        .padding()
                                        .background(Color.white)
                                        .cornerRadius(6)
                                }
                                
                                VStack(alignment: .leading) {
                                    Text("Fat (g)")
                                        .font(.caption2)
                                    TextField("0", text: $fat)
                                        .keyboardType(.decimalPad)
                                        .padding()
                                        .background(Color.white)
                                        .cornerRadius(6)
                                }
                            }
                        }
                        
                        // Time
                        VStack(alignment: .leading) {
                            Text("Time")
                                .font(.caption)
                                .fontWeight(.semibold)
                            
                            DatePicker("Select Time", selection: $selectedTime, displayedComponents: .hourAndMinute)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(8)
                        }
                        
                        // Emotion
                        VStack(alignment: .leading, spacing: 8) {
                            Text("How were you feeling?")
                                .font(.caption)
                                .fontWeight(.semibold)
                            
                            HStack(spacing: 10) {
                                ForEach(Emotion.allCases, id: \.self) { emotion in
                                    Button(action: { selectedEmotion = emotion }) {
                                        Text(emotion.displayName)
                                            .font(.system(size: 20))
                                            .frame(maxWidth: .infinity)
                                            .padding()
                                            .background(selectedEmotion == emotion ? Color.blue.opacity(0.2) : Color.white)
                                            .cornerRadius(8)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 8)
                                                    .stroke(selectedEmotion == emotion ? Color.blue : Color.clear, lineWidth: 2)
                                            )
                                    }
                                }
                            }
                        }
                        
                        // Notes
                        VStack(alignment: .leading) {
                            Text("Notes")
                                .font(.caption)
                                .fontWeight(.semibold)
                            
                            TextEditor(text: $notes)
                                .frame(height: 80)
                                .padding(4)
                                .background(Color.white)
                                .cornerRadius(8)
                        }
                        
                        // Save Button
                        Button(action: saveFoodLog) {
                            Text("Save Food Log")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(8)
                        }
                        .disabled(foodName.isEmpty || calories.isEmpty)
                    }
                    .padding()
                }
            }
            .navigationTitle("Add Food Log")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
            }
        }
    }
    
    private func saveFoodLog() {
        guard let calorieValue = Int(calories) else { return }
        
        let dateWithTime = Calendar.current.date(bySettingHour: Calendar.current.component(.hour, from: selectedTime),
                                                  minute: Calendar.current.component(.minute, from: selectedTime),
                                                  second: 0,
                                                  of: selectedDate) ?? selectedDate
        
        let proteinValue = Double(protein) ?? 0
        let carbsValue = Double(carbs) ?? 0
        let fatValue = Double(fat) ?? 0
        
        let foodLog = FoodLog(
            foodName: foodName,
            calories: calorieValue,
            protein: proteinValue,
            carbs: carbsValue,
            fat: fatValue,
            date: selectedDate,
            time: dateWithTime,
            notes: notes.isEmpty ? nil : notes,
            emotion: selectedEmotion
        )
        
        dataManager.addFoodLog(foodLog)
        isPresented = false
    }
}

#Preview {
    FoodLoggingView()
        .environmentObject(DataManager())
}
