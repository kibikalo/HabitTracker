import SwiftUI

struct GridLayoutView: View {
    
    let habits: Habits
    
    init(habits: Habits) {
        self.habits = habits
    }
    
    let columns = [
        GridItem(.adaptive(minimum: 150))
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(habits.habits) { habit in
                    NavigationLink {
                        Text(habit.title)
                    } label: {
                        VStack () {
                            HStack {
                                Image(systemName: "calendar")
                                Text(habit.title)
                            }
                            .padding()
                            
                            Button("Check-In", systemImage: "plus") {
                                print("checked in for \(habit.title)")
                            }
                            .padding()
                        }
                        .padding()
                        .clipShape(.rect(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(.black)
                        )
                    }
                }
            }
        }
    }
}

#Preview {
    let store = Habits()
    store.habits = [
        Habit(title: "Reading"),
        Habit(title: "Exercise"),
        Habit(title: "Meditation")
    ]
    return GridLayoutView(habits: store)
}
