import SwiftUI

struct MenuBarContentView: View {
    @Environment(\.openWindow) private var openWindow
    @Environment(\.dismissWindow) private var dismissWindow
    @StateObject private var viewModel = MenuBarViewModel() // Ensure WindowViewModel is defined
    
    var body: some View {
        VStack(spacing: 12) {
            Text("Hello from the menu bar!")
                .font(.headline)
            
            // Toggle button using ViewModel state
            Button(action: {
                viewModel.toggleWindow() // Must be a method in WindowViewModel
            }) {
                Text("Toggle Window")
                    .font(.headline)
                    .padding()
                    .background(viewModel.windowState.isOpen ? Color.green : Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            
            // Show Window button
            Button("Show Window") {
                openWindow(id: "main")
            }
            Button("Quit App") {
                NSApplication.shared.terminate(nil)
            }
        }
        .padding()
        .onChange(of: viewModel.windowState.isOpen, initial: false) { oldValue, newValue in
            if (newValue == true) {
                openWindow(id: "main")
            } else {
                dismissWindow(id: "main")
            }
        }
        
    }
}
