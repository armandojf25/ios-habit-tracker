import SwiftUI

struct AddHabitView: View {
    @EnvironmentObject var store: HabitStore
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var icon = "star.fill"

    let icons = ["star.fill", "heart.fill", "book.fill", "figure.run", "drop.fill", "moon.fill", "brain.head.profile", "leaf.fill"]

    var body: some View {
        NavigationView {
            Form {
                Section("Name") { TextField("Habit name", text: $name) }
                Section("Icon") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 15) {
                        ForEach(icons, id: \.self) { ic in
                            Image(systemName: ic).font(.title2)
                                .padding(10).background(icon == ic ? Color.accentColor.opacity(0.2) : Color.clear)
                                .cornerRadius(8).onTapGesture { icon = ic }
                        }
                    }
                }
            }
            .navigationTitle("New Habit")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { store.addHabit(Habit(name: name, icon: icon)); dismiss() }.disabled(name.isEmpty)
                }
            }
        }
    }
}
