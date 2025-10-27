import Foundation

struct Habit: Identifiable, Codable {
    var id = UUID()
    var title: String
    var entries: [Entry]?
    
    struct Entry: Identifiable, Codable {
        var id = UUID()
        var date: Date
        var note: String
    }
}
