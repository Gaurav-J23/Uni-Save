//
//  LessonDetailView.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

struct LessonDetailView: View {
    let module: LessonModule
    @EnvironmentObject var store: AppStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(module.title)
                    .font(.largeTitle).bold()

                Text(module.description)
                    .foregroundStyle(.secondary)

                Divider()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Your Progress").font(.headline)
                    ProgressView(value: current.progress).tint(.green)
                    Text("\(Int(current.progress * 100))% complete")
                        .font(.caption).foregroundStyle(.secondary)
                }

                Divider()

                NavigationLink("Play Mini-Games") {
                    MiniGameRouter(lessonTitle: module.title)
                }
                .buttonStyle(.borderedProminent)

                Button("Mark Lesson Complete") {
                    updateProgress(by: 0.25)
                }
                .buttonStyle(.bordered)

                Spacer()
            }
            .padding()
        }
        .navigationTitle(module.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: helpers
    private var current: LessonModule {
        store.lessons.first(where: { $0.id == module.id }) ?? module
    }

    private func updateProgress(by delta: Double) {
        if let idx = store.lessons.firstIndex(where: { $0.id == module.id }) {
            store.lessons[idx].progress = min(1.0, store.lessons[idx].progress + delta)
            store.save()
        }
    }
}

#Preview {
    LessonDetailView(module: LessonModule(title: "Understanding Credit",
                                          description: "Learn how credit impacts your financial future.",
                                          progress: 0.3))
    .environmentObject(AppStore())
}
