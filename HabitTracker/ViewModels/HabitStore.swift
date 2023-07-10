import SwiftUI

class HabitStore: ObservableObject {
    @Published var habits: [Habit] = [] {
        didSet { save() }
    }

    init() { load() }

    func addHabit(_ habit: Habit) { habits.append(habit) }

    func toggleToday(for id: UUID) {
        guard let idx = habits.firstIndex(where: { $0.id == id }) else { return }
        if habits[idx].isCompletedToday() {
            habits[idx].completedDates.removeAll { Calendar.current.isDateInToday($0) }
        } else {
            habits[idx].completedDates.append(Date())
        }
    }

    func delete(at offsets: IndexSet) { habits.remove(atOffsets: offsets) }

    private func save() {
        if let data = try? JSONEncoder().encode(habits) {
            UserDefaults.standard.set(data, forKey: "habits")
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: "habits"),
           let decoded = try? JSONDecoder().decode([Habit].self, from: data) {
            habits = decoded
        }
    }
}
