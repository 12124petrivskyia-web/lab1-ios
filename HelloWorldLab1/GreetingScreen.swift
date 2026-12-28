import SwiftUI

struct GreetingScreen: View {
    @State private var showDetails = false

    private let greeting = "Привіт, iOS!"
    private let technologies = ["SwiftUI", "Xcode", "Git"]

    var body: some View {
        ZStack {
            background
            content
        }
    }

    private var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.08, green: 0.18, blue: 0.36),
                Color(red: 0.03, green: 0.08, blue: 0.18)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: 16) {
            header
            Text(greeting)
                .font(.system(size: 32, weight: .heavy, design: .rounded))
                .foregroundStyle(.white)
            detailsButton
            if showDetails {
                details
            }
        }
        .padding(24)
        .frame(maxWidth: 420, alignment: .leading)
    }

    private var header: some View {
        HStack(spacing: 8) {
            Image(systemName: "iphone.gen3")
            Text("Мій перший додаток")
                .fontWeight(.semibold)
        }
        .font(.headline)
        .foregroundStyle(.mint)
    }

    private var detailsButton: some View {
        Button(showDetails ? "Сховати деталі" : "Показати деталі") {
            withAnimation(.easeInOut(duration: 0.2)) {
                showDetails.toggle()
            }
        }
        .buttonStyle(.borderedProminent)
    }

    private var details: some View {
        VStack(alignment: .leading, spacing: 6) {
            ForEach(technologies, id: \.self) { item in
                Label(item, systemImage: "checkmark.circle.fill")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
            }
        }
    }
}

#Preview {
    GreetingScreen()
}
