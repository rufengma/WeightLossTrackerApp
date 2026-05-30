import Foundation

struct FoodLog: Identifiable, Codable {
    let id: String
    let foodName: String
    let calories: Int
    let protein: Double
    let carbs: Double
    let fat: Double
    let date: Date
    let time: Date
    let notes: String?
    let emotion: Emotion?
    
    init(foodName: String, calories: Int, protein: Double = 0, carbs: Double = 0, 
         fat: Double = 0, date: Date = Date(), time: Date = Date(), 
         notes: String? = nil, emotion: Emotion? = nil) {
        self.id = UUID().uuidString
        self.foodName = foodName
        self.calories = calories
        self.protein = protein
        self.carbs = carbs
        self.fat = fat
        self.date = date
        self.time = time
        self.notes = notes
        self.emotion = emotion
    }
}

enum Emotion: String, Codable, CaseIterable {
    case happy = "😊"
    case neutral = "😐"
    case sad = "😢"
    case stressed = "😰"
    case excited = "🤩"
    case tired = "😴"
    
    var displayName: String {
        self.rawValue
    }
}
