//
//  AddWeightView.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData

struct AddWeightView: View {
    // MARK: - Dependencies
    let pet: Pet
    
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - State (Form Verileri)
    @State private var date: Date = .now
    @State private var weightInKg: Double = 0.0
    
    // MARK: - UI States (Animasyonlar)
    @State private var highlightWeight = false
    @State private var highlightDate = false
    
    private var numberFormatter: NumberFormatter {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.maximumFractionDigits = 2
        return f
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Date")
                            .font(.headline).foregroundStyle(.secondary)
                        
                        DatePicker("", selection: $date, displayedComponents: .date)
                            .datePickerStyle(.compact)
                            .labelsHidden()
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(.ultraThinMaterial)
                                    .shadow(color: .black.opacity(0.08), radius: 5)
                            )
                            .scaleEffect(highlightDate ? 1.02 : 1)
                            .animation(.easeOut(duration: 0.2), value: highlightDate)
                            .onChange(of: date) {
                                triggerHaptic()
                                animate(field: $highlightDate)
                            }
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Kilo (kg)")
                            .font(.headline).foregroundStyle(.secondary)
                        
                        HStack {
                            Image(systemName: "scalemass.fill")
                                .foregroundStyle(.blue)
                                .font(.system(size: 20))
                            
                            TextField("0.0", value: $weightInKg, formatter: numberFormatter)
                                .keyboardType(.decimalPad)
                                .font(.title3.bold())
                                .padding(.vertical, 12)
                        }
                        .padding(.horizontal)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.ultraThinMaterial)
                                .shadow(color: .black.opacity(0.08), radius: 5)
                        )
                        .scaleEffect(highlightWeight ? 1.02 : 1)
                        .animation(.easeOut(duration: 0.2), value: highlightWeight)
                        .onChange(of: weightInKg) {
                            triggerHaptic()
                            animate(field: $highlightWeight)
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer().frame(height: 40)
                }
                .padding(.top, 24)
            }
            .background(Color.gray.opacity(0.05))
            .navigationTitle("Add New Weight")
            .navigationBarTitleDisplayMode(.inline)
            .ignoresSafeArea(.keyboard, edges: .bottom)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        save()
                        triggerSuccessHaptic()
                        dismiss()
                    }
                    .disabled(weightInKg <= 0)
                    .fontWeight(.bold)
                }
            }
            
        }
    }
    
    // MARK: - KRİTİK DÜZELTME BURADA
    private func save() {
        let newEntry = WeightEntry(date: date, weightInKg: weightInKg)
        pet.weightEntries?.append(newEntry)
    }
    
    // Animasyon ve Haptic Fonksiyonları
    private func animate(field: Binding<Bool>) {
        field.wrappedValue = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            field.wrappedValue = false
        }
    }
    
    private func triggerHaptic() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }
    
    private func triggerSuccessHaptic() {
        UINotificationFeedbackGenerator().notificationOccurred(.success)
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
    
    AddWeightView(pet: samplePet)
        .modelContainer(for: [
            Pet.self,
            WeightEntry.self,
            ActivityLog.self,
            FoodLog.self,
            HealthRecord.self,
            AllergyNote.self
        ], inMemory: true)
}
