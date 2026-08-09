// WindowViewModel.swift
import Foundation
import Combine
import Logging

class MenuBarViewModel: ObservableObject {
    @Published var windowState = WindowState(isOpen: false)
    
    private let logger = Logger(label: "WindowViewModel")
    
    func toggleWindow() {
        windowState.isOpen.toggle()
        logger.info("Toggling window state after toggle: \(windowState.isOpen)")
    }
}
