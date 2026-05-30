import Foundation

struct User: Codable {
    let id: String
    let username: String
    let email: String
    let createdAt: Date
    
    init(id: String, username: String, email: String) {
        self.id = id
        self.username = username
        self.email = email
        self.createdAt = Date()
    }
}
