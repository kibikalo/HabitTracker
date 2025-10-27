import SwiftUI

struct AddHabitView: View {
    @State private var title = ""
    
    @Environment(\.dismiss) var dismiss
    
    var habits: Habits
    
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    TextField("Title", text: $title)
                        .disableAutocorrection(true)
                }
            }
            .navigationBarTitle("Add Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem (placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark",role: .cancel) {
                        dismiss()
                    }
                    .tint(.red)
                }
                
                ToolbarItem (placement: .confirmationAction) {
                    Button("Save", systemImage: "checkmark") {
                        let habit = Habit(title: title)
                        habits.habits.append(habit)
                        dismiss()
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
    }
}

#Preview {
    AddHabitView(habits: Habits())
}
