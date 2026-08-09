import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationSplitView {
            // Sidebar navigation
            List {
                NavigationLink("Section 1", destination: Text("Section 1 Content"))
                NavigationLink("Section 2", destination: Text("Section 2 Content"))
                NavigationLink("Section 3", destination: Text("Section 3 Content"))
            }
            .listStyle(SidebarListStyle())
        } detail: {
            // Main content area
            Text("Select an item from the sidebar")
                .padding()
        }
        .toolbar {
            ToolbarItem(placement: .navigation) {
                Button(action: {}) {
                    Label("Add Item", systemImage: "plus")
                }
            }
            ToolbarItem(placement: .automatic) {
                Button(action: {}) {
                    Label("Search", systemImage: "magnifyingglass")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
