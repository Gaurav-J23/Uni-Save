//
//  RootView.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/16/25.
//


import SwiftUI

struct RootView: View {
    @EnvironmentObject var store: AppStore

    var body: some View {
        Group {
            if store.profile.hasSeenWelcome {
                HomeView()
            } else {
                WelcomeView()
            }
        }
    }
}
