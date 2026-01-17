//
//  amuse_App.swift
//  amusé
//
//  Created by Anthony Li on 12/16/25.
//

import SwiftUI
import SwiftData

@main
struct amuse_App: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            MaimaiLocation.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    static func refresh(context: ModelContext) async throws {
        try context.delete(model: MaimaiLocation.self)
        
        for region in 1001...1014 {
            for store in try await LocationAPI.getMaimaiLocations(from: .interational(region: region)) {
                context.insert(store)
            }
        }
    }
    
    func refresh() async throws {
        let context = sharedModelContainer.mainContext
        try await Self.refresh(context: context)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .task {
                    let context = sharedModelContainer.mainContext
                    
                    do {
                        if try context.fetchCount(FetchDescriptor<MaimaiLocation>()) > 0 {
                            return
                        }
                        
                        try await refresh()
                    } catch {
                        print(error)
                    }
                }
        }
        .commands {
            CommandGroup(after: .newItem) {
                Button("Refresh", systemImage: "arrow.clockwise") {
                    Task {
                        try await refresh()
                    }
                }
            }
        }
        .modelContainer(sharedModelContainer)
    }
}
