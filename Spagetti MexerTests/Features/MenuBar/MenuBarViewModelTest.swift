//
//  MenuBarViewModelTest.swift
//  Spagetti MexerTests
//
//  Created by Arvi on 10/08/26.
//

import Testing
@testable import Spagetti_Mexer

struct MenuBarViewModelTest {

    @Test func toggleWindowTogglesBackAndForth() async {
        let menuBarViewModel = await MenuBarViewModel()
        let initialIsWindowOpen = await menuBarViewModel.windowState.isOpen

        await menuBarViewModel.toggleWindow()
        let afterFirstToggle = await menuBarViewModel.windowState.isOpen
        #expect(afterFirstToggle == !initialIsWindowOpen)

        await menuBarViewModel.toggleWindow()
        let afterSecondToggle = await menuBarViewModel.windowState.isOpen
        #expect(afterSecondToggle == initialIsWindowOpen)
    }

}
