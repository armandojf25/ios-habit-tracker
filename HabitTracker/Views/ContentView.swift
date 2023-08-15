import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: HabitStore
    @State private var showAdd = false

    var body: some View {
        NavigationView {
            List {
                ForEach(store.habits) { habit in
                    HabitRow(habit: habit) {
                        store.toggleToday(for: habit.id)
                    }
                }
                .onDelete(perform: store.delete)
            }
            .navigationTitle("Habits")
            .toolbar {
                Button(action: { showAdd = true }) {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showAdd) {
                AddHabitView()
            }
        }
    }
}

struct HabitRow: View {
    let habit: Habit
    let onToggle: () -> Void

    var body: some View {
        HStack {
            Image(systemName: habit.icon).foregroundColor(.accentColor).font(.title2)
            VStack(alignment: .leading) {
                Text(habit.name).font(.headline)
                Text("🔥 \(habit.streak) day streak").font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Button(action: onToggle) {
                Image(systemName: habit.isCompletedToday() ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(habit.isCompletedToday() ? .green : .gray)
            }
        }.padding(.vertical, 4)
    }
}

