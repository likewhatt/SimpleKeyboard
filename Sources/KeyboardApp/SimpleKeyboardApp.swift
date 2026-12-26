
import SwiftUI

@main
struct SimpleKeyboardApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "keyboard")
                .font(.system(size: 55))
                .foregroundColor(.blue)

            Text("Simple Keyboard")
                .font(.largeTitle.bold())

            Text("Enable Simple Keyboard in your iPhone settings.")

            VStack(alignment: .leading, spacing: 12) {
                Text("1. Open Settings")
                Text("2. General → Keyboard")
                Text("3. Keyboards → Add New Keyboard")
                Text("4. Select Simple Keyboard")
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.gray.opacity(0.12))
            .cornerRadius(14)

            Spacer()
        }
        .padding()
    }
}
