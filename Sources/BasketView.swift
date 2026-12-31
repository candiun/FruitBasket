import SwiftUI

struct Fruit: Identifiable {
    let name: String
    let picture: String
    let price: Double
    let color: Color
    var count: Int
    var id: String { name }
}

extension Color {
    /// A calm green for buttons and highlights, instead of the bright default green.
    static let leaf = Color(red: 0.24, green: 0.50, blue: 0.39)
}

struct BasketView: View {
    @State private var fruits = [
        Fruit(name: "Mango", picture: "🥭", price: 1.80, color: Color(red: 0.93, green: 0.68, blue: 0.38), count: 2),
        Fruit(name: "Cherries", picture: "🍒", price: 3.50, color: Color(red: 0.86, green: 0.46, blue: 0.54), count: 1),
        Fruit(name: "Kiwi", picture: "🥝", price: 0.60, color: Color(red: 0.60, green: 0.76, blue: 0.56), count: 4),
        Fruit(name: "Blueberries", picture: "🫐", price: 2.90, color: Color(red: 0.56, green: 0.62, blue: 0.84), count: 1),
        Fruit(name: "Pineapple", picture: "🍍", price: 3.20, color: Color(red: 0.92, green: 0.78, blue: 0.42), count: 1),
    ]

    var body: some View {
        NavigationStack {
            List {
                ForEach($fruits) { $fruit in
                    FruitRow(fruit: $fruit)
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("Basket")
        }
    }
}

struct FruitRow: View {
    @Binding var fruit: Fruit

    var body: some View {
        HStack(spacing: 14) {
            Text(fruit.picture)
                .font(.system(size: 30))
                .frame(width: 56, height: 56)
                .background(fruit.color.opacity(0.17), in: .rect(cornerRadius: 16))
            VStack(alignment: .leading, spacing: 3) {
                Text(fruit.name).font(.headline)
                Text(fruit.price, format: .currency(code: "EUR"))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            HStack(spacing: 12) {
                Button("Remove \(fruit.name)", systemImage: "minus.circle") { fruit.count = max(0, fruit.count - 1) }
                    .foregroundStyle(.secondary)
                Text(fruit.count, format: .number)
                    .font(.body.weight(.semibold).monospacedDigit())
                    .frame(minWidth: 18)
                Button("Add \(fruit.name)", systemImage: "plus.circle.fill") { fruit.count += 1 }
                    .foregroundStyle(Color.leaf)
            }
            .font(.title3)
            .labelStyle(.iconOnly)
            .buttonStyle(.borderless)
        }
        .padding(.vertical, 5)
    }
}
