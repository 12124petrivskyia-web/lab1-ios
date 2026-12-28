import SwiftUI

/// Головний екран застосунку.
/// Початкова версія містить текст "Hello word", який потрібно змінити за завданням 7.
struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "swift")
                .font(.system(size: 64, weight: .semibold))
                .foregroundStyle(.orange)
                .accessibilityHidden(true)

            Text("Hello word")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .accessibilityIdentifier("greetingText")
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(uiColor: .systemBackground))
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
