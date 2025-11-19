//
//  AddFoodView.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData

struct AddFoodView: View {
    let pet: Pet
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var date: Date = .now
    @State private var foodName: String = ""
    @State private var amount: String = ""
    @State private var isWater: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle(isOn: $isWater.animation()) {
                        Text("Water Tracking?")
                    }
                }
                
                Section(header: Text(isWater ? "Water Details" : "Meal Details")) {
                    DatePicker("Date and Time", selection: $date)
                    
                    if !isWater {
                        TextField("Food Name", text: $foodName)
                    }
                    
                    TextField(isWater ? "Amount (ml)" : "Amount (gr / measure)", text: $amount)
                        .keyboardType(isWater ? .numberPad : .default)
                }
            }
            .navigationTitle(isWater ? "Add Water Log" : "Add Meal Log")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveFoodLog()
                        dismiss()
                    }
                    .disabled(amount.isEmpty || (!isWater && foodName.isEmpty)) // Gerekli alanlar dolu olmalı
                }
            }
        }
    }
    
    private func saveFoodLog() {
        let newLog = FoodLog(
            date: date,
            foodName: isWater ? "Water" : foodName,
            amount: amount,
            isWater: isWater
        )
        if pet.foodLogs == nil {
            pet.foodLogs = []
        }
        pet.foodLogs?.append(newLog)
    }
}

#Preview {
    let samplePet = Pet(
        name: "Mia",
        breed: "British Shorthair",
        gender: .girl,
        birthDate: Calendar.current.date(byAdding: .year, value: -2, to: Date()) ?? .now,
        petType: .cat
    )
    return AddFoodView(pet: samplePet)
        .modelContainer(for: [Pet.self, FoodLog.self], inMemory: true)
}

