//
//  WeightChartView.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 17.11.2025.
//

import SwiftUI
import SwiftData
import Charts

struct WeightChartView: View {
    let pet: Pet
    
    var sortedWeights: [WeightEntry] {
        pet.weightEntries?.sorted(by: { $0.date < $1.date }) ?? []
    }
    
    var body: some View {
        if sortedWeights.isEmpty {
            ContentUnavailableView("No Data for Chart", systemImage: "chart.line.uptrend.xyaxis")
        } else {
            Chart(sortedWeights) { entry in
                LineMark(
                    x: .value("Date", entry.date, unit: .day),
                    y: .value("Kilo (kg)", entry.weightInKg)
                )
                .interpolationMethod(.monotone)
                .symbol(by: .value("Date", entry.date))
                
                PointMark(
                    x: .value("Date", entry.date, unit: .day),
                    y: .value("Kilo (kg)", entry.weightInKg)
                )
                .foregroundStyle(.blue)
                
            }
            .chartYScale(domain: .automatic(includesZero: false))
            .frame(height: 200)
            .padding(.top)
        }
    }
}

#Preview {
    let samplePet: Pet = {
        let pet = Pet(
            name: "Karabaş",
            breed: "Golden Retriever",
            gender: .boy,
            birthDate: Calendar.current.date(byAdding: .year, value: -3, to: .now) ?? .now,
            petType: .dog
        )
        let entries = [
            WeightEntry(date: Calendar.current.date(byAdding: .day, value: -30, to: .now) ?? .now, weightInKg: 24.2),
            WeightEntry(date: Calendar.current.date(byAdding: .day, value: -20, to: .now) ?? .now, weightInKg: 24.8),
            WeightEntry(date: Calendar.current.date(byAdding: .day, value: -10, to: .now) ?? .now, weightInKg: 25.1),
            WeightEntry(date: .now, weightInKg: 25.0)
        ]
        // İlişkiyi kur
        entries.forEach { $0.pet = pet }
        pet.weightEntries = entries
        return pet
    }()
    
    WeightChartView(pet: samplePet)
        .modelContainer(for: [Pet.self, WeightEntry.self], inMemory: true)
}
