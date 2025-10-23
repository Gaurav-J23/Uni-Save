//
//  WelcomeView.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/16/25.
//


import SwiftUI

struct WelcomeView: View {
    @EnvironmentObject var store: AppStore

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 20)

            Text(greetingTitle())
                .font(.largeTitle).bold()
                .multilineTextAlignment(.center)

            Text("UniSafe helps you spot impulsive spending, see long-term tradeoffs, and learn money skills tailored to you.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(.secondary.opacity(0.25))
                .frame(height: 160)
                .overlay(
                    VStack(spacing: 8) {
                        Text("What you'll do").font(.headline)
                        Text("• Track impulse buys\n• Compare Spent vs Saved\n• Learn credit, taxes, budgeting")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                )
                .padding(.horizontal)

            Spacer()

            Button {
                store.markWelcomeSeen()
            } label: {
                Text("Continue").frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal)

            Button { store.markWelcomeSeen() } label: {
                Text("Skip for now").font(.footnote)
            }

            Spacer(minLength: 24)
        }
    }

    private func greetingTitle() -> String {
        let h = Calendar.current.component(.hour, from: Date())
        switch h {
        case 5..<12:  return "Good Morning"
        case 12..<17: return "Good Afternoon"
        default:      return "Good Evening"
        }
    }
}
