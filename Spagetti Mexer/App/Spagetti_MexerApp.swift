import SwiftUI

@main
struct my_app: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    private let menuBarManager = MenuBarManager()

    var body: some Scene {
        WindowGroup(id: "main") {
            ContentView()
                .frame(minWidth: 300, maxWidth: .infinity, minHeight: 200, maxHeight: .infinity)
        }
        .defaultLaunchBehavior(.suppressed)
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        false // keep running in the menu bar even with no windows open
    }
}
