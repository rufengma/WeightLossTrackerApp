import Foundation

struct WeightLog: Identifiable, Codable {
    let id: String
    let weight: Double
    let unit: WeightUnit
    let date: Date
    let time: Date
    let notes: String?
    let emotion: Emotion?
    
    init(weight: Double, unit: WeightUnit = .kg, date: Date = Date(), 
         time: Date = Date(), notes: String? = nil, emotion: Emotion? = nil) {
        self.id = UUID().uuidString
        self.weight = weight
        self.unit = unit
        self.date = date
        self.time = time
        self.notes = notes
        self.emotion = emotion
    }
}

enum WeightUnit: String, Codable, CaseIterable {
    case kg = "kg"
    case lb = "lb"
}
