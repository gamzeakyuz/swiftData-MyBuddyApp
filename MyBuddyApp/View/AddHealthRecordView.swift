//
//  AddHealthRecordView.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData

struct AddHealthRecordView: View {
    
    let pet: Pet
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var date: Date = .now
    @State private var recordType: HealthRecordType = .vetVisit
    @State private var notes: String = ""
    @State private var addNextDueDate: Bool = false
    @State private var nextDueDate: Date = .now
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Registration Details") {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    
                    Picker("Record Type", selection: $recordType) {
                        ForEach(HealthRecordType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                    
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(4...)
                }
                
                Section("Follow") {
                    Toggle("Add Next Appointment/Date", isOn: $addNextDueDate.animation())
                    
                    if addNextDueDate {
                        DatePicker("Next Date", selection: $nextDueDate, displayedComponents: .date)
                    }
                }
            }
            .navigationTitle("Add Health Record")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveRecord()
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func saveRecord() {
        let newRecord = HealthRecord(
            date: date,
            recordType: recordType,
            notes: notes,
            nextDueDate: addNextDueDate ? nextDueDate : nil
        )
        
        pet.healthRecords.append(newRecord)
    }
}

#Preview {
    let samplePet = Pet(
        name: "Mırmır",
        breed: "Tekir",
        gender: .girl,
        birthDate: Calendar.current.date(byAdding: .year, value: -2, to: Date()) ?? .now,
        petType: .cat
    )
    
    return AddHealthRecordView(pet: samplePet)
        .modelContainer(for: [
            Pet.self,
            WeightEntry.self,
            ActivityLog.self,
            FoodLog.self,
            HealthRecord.self,
            AllergyNote.self
        ], inMemory: true)
}
