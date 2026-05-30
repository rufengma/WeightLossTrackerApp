import SwiftUI

struct WeightTrackingView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var showAddWeightSheet = false
    @State private var selectedDate = Date()
    
    var filteredWeightLogs: [WeightLog] {
        let calendar = Calendar.current
        let selectedStartOfDay = calendar.startOfDay(for: selectedDate)
        let nextDay = calendar.date(byAdding: .day, value: 1, to: selectedStartOfDay) ?? Date()
        
        return dataManager.weightLogs.filter { log in
            log.date >= selectedStartOfDay && log.date < nextDay
        }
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
                    
                    // Latest Weight
                    if let latestWeight = dataManager.getLatestWeight() {
                        VStack(spacing: 8) {
                            Text("Latest Weight")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Text(String(format: "%.1f", latestWeight))
                                .font(.title)
                                .fontWeight(.bold)
                            Text("kg")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    
                    // Weight Logs List
                    if filteredWeightLogs.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "scalemass")
                                .font(.system(size: 40))
                                .foregroundColor(.gray)
                            Text("No weight logs yet")
                                .foregroundColor(.gray)
                            Text("Log your weight to track progress!")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding()
                    } else {
                        List {
                            ForEach(filteredWeightLogs.sorted { $0.date > $1.date }) { log in
                                WeightLogRow(weightLog: log)
                            }
                            .onDelete { indexSet in
                                for index in indexSet {
                                    dataManager.deleteWeightLog(filteredWeightLogs[index])
                                }
                            }
                        }
                        .scrollContentBackground(.hidden)
                    }
                    
                    Spacer()
                }
            }
            .navigationTitle("Weight Tracking")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showAddWeightSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddWeightSheet) {
                AddWeightView(isPresented: $showAddWeightSheet, selectedDate: selectedDate)
                    .environmentObject(dataManager)
            }
        }
    }
}

struct WeightLogRow: View {
    let weightLog: WeightLog
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading) {
                    Text("\(String(format: "%.1f", weightLog.weight)) \(weightLog.unit.rawValue)")
                        .fontWeight(.semibold)
                    Text(weightLog.date.formatted(date: .abbreviated, time: .shortened))
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                if let emotion = weightLog.emotion {
                    Text(emotion.displayName)
                        .font(.caption)
                }
            }
            
            if let notes = weightLog.notes, !notes.isEmpty {
                Text(notes)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}

struct AddWeightView: View {
    @EnvironmentObject var dataManager: DataManager
    @Binding var isPresented: Bool
    @State private var weight = ""
    @State private var weightUnit: WeightUnit = .kg
    @State private var selectedEmotion: Emotion? = nil
    @State private var notes = ""
    @State private var selectedTime = Date()
    let selectedDate: Date
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 16) {
                        // Weight Input
                        VStack(alignment: .leading) {
                            Text("Weight")
                                .font(.caption)
                                .fontWeight(.semibold)
                            
                            HStack {
                                TextField("Enter weight", text: $weight)
                                    .keyboardType(.decimalPad)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(8)
                                
                                Picker("Unit", selection: $weightUnit) {
                                    ForEach(WeightUnit.allCases, id: \.self) { unit in
                                        Text(unit.rawValue).tag(unit)
                                    }
                                }
                                .pickerStyle(.segmented)
                                .frame(width: 80)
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
                        Button(action: saveWeightLog) {
                            Text("Save Weight Log")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(8)
                        }
                        .disabled(weight.isEmpty)
                    }
                    .padding()
                }
            }
            .navigationTitle("Add Weight Log")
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
    
    private func saveWeightLog() {
        guard let weightValue = Double(weight) else { return }
        
        let dateWithTime = Calendar.current.date(bySettingHour: Calendar.current.component(.hour, from: selectedTime),
                                                  minute: Calendar.current.component(.minute, from: selectedTime),
                                                  second: 0,
                                                  of: selectedDate) ?? selectedDate
        
        let weightLog = WeightLog(
            weight: weightValue,
            unit: weightUnit,
            date: selectedDate,
            time: dateWithTime,
            notes: notes.isEmpty ? nil : notes,
            emotion: selectedEmotion
        )
        
        dataManager.addWeightLog(weightLog)
        isPresented = false
    }
}

#Preview {
    WeightTrackingView()
        .environmentObject(DataManager())
}
