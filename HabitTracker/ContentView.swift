import SwiftUI

struct ContentView: View {
    
    @State private var habits = Habits()
    @State private var isAddNewShowing = false
    
    var body: some View {
        NavigationStack {
            GridLayoutView(habits: habits)
            .toolbar {
                ToolbarItem {
                    Button {
                        isAddNewShowing.toggle()
                    } label: {
                        Label("Add Habit", systemImage: "pencil")
                    }
                }
            }
            .sheet(isPresented: $isAddNewShowing) {
                AddHabitView(habits: habits)
            }
        }
        
    }
}

#Preview {
    ContentView()
}
