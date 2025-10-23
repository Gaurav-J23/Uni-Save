//
//  SpendSenseApp.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/16/25.
//


import SwiftUI

@main
struct SpendSenseApp: App {
    @StateObject private var store = AppStore()
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
        }
    }
}
