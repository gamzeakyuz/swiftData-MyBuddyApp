//
//  AddActivityView.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 17.11.2025.
//

import SwiftUI
import SwiftData

struct AddActivityView: View {
    let pet: Pet
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var date: Date = .now
    @State private var activityType: String = "Walking"
    @State private var durationInMinutes: Int = 30
    @State private var notes: String = ""
    
    let commonActivities = ["Walking", "Playing", "Running", "Training", "Other"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Activity Details") {
                    DatePicker("Tarih", selection: $date, displayedComponents: .date)
                    
                    Picker("Activity Type", selection: $activityType) {
                        ForEach(commonActivities, id: \.self) { activity in
                            Text(activity).tag(activity)
                        }
                    }
                    
                    Stepper("Duration: \(durationInMinutes) minute", value: $durationInMinutes, in: 5...240, step: 5)
                }
                
                Section("Notes") {
                    TextField("Notes on the activity...", text: $notes, axis: .vertical)
                        .lineLimit(3...)
                }
            }
            .navigationTitle("Add Activity Record")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveActivity()
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func saveActivity() {
        let newActivity = ActivityLog(
            date: date,
            activityType: activityType,
            durationInMinutes: durationInMinutes,
            notes: notes
        )
        pet.activityLogs?.append(newActivity)
    }
    
}

#Preview {
    let samplePet = Pet(
        name: "Buddy",
        breed: "Golden Retriever",
        gender: .boy,
        birthDate: Calendar.current.date(byAdding: .year, value: -3, to: Date()) ?? .now,
        petType: .dog
    )
    
    return AddActivityView(pet: samplePet)
        .modelContainer(for: [
            Pet.self,
            ActivityLog.self
        ], inMemory: true)
}
