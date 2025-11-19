//
//  MyBuddyAppApp.swift
//  MyBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData

@main
struct MyBuddyAppApp: App {
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [
                            Pet.self,
                            WeightEntry.self,
                            ActivityLog.self,
                            FoodLog.self,
                            HealthRecord.self,
                            AllergyNote.self
                        ])
        }
    }
}
