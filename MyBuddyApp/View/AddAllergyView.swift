//
//  AddAllergyView.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData

struct AddAllergyView: View {
    let pet: Pet
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var allergen: String = ""
    @State private var reaction: String = ""
    @State private var severity: SeverityType = .mild
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Allergy Details") {
                    TextField("Allergen (e.g. Chicken, Pollen)", text: $allergen)
                    Picker("Level of Severity", selection: $severity) {
                        ForEach(SeverityType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                }
                
                Section("Observed Reaction") {
                    TextField("Reaction (e.g., Itching, Vomiting)", text: $reaction, axis: .vertical)
                        .lineLimit(3...)
                }
            }
            .navigationTitle("Add Allergy Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveAllergyNote()
                        dismiss()
                    }
                    .disabled(allergen.isEmpty) // Alerjen boş olamaz
                }
            }
        }
    }
    
    private func saveAllergyNote() {
        let newNote = AllergyNote(
            allergen: allergen,
            reaction: reaction,
            severity: severity
        )
        pet.allergyNotes.append(newNote)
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
    
    return AddAllergyView(pet: samplePet)
        .modelContainer(for: [
            Pet.self,
            WeightEntry.self,
            ActivityLog.self,
            FoodLog.self,
            HealthRecord.self,
            AllergyNote.self
        ], inMemory: true)
}
