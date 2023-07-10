import Foundation

struct Habit: Identifiable, Codable {
    let id: UUID
    var name: String
    var icon: String
    var color: String
    var targetDays: Int
    var completedDates: [Date]
    var createdAt: Date

    init(name: String, icon: String = "star.fill", color: String = "blue", targetDays: Int = 7) {
        self.id = UUID(); self.name = name; self.icon = icon; self.color = color
        self.targetDays = targetDays; self.completedDates = []; self.createdAt = Date()
    }

    var streak: Int {
        var count = 0; var date = Date()
        let cal = Calendar.current
        while completedDates.contains(where: { cal.isDate($0, inSameDayAs: date) }) {
            count += 1; date = cal.date(byAdding: .day, value: -1, to: date)!
        }
        return count
    }

    func isCompletedToday() -> Bool {
        completedDates.contains { Calendar.current.isDateInToday($0) }
    }
}
