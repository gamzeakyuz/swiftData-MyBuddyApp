//
//  DetailPetView.swift
//  MyBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData
import Charts

struct DetailPetView: View {
    
    @Bindable var pet: Pet
    @Environment(\.modelContext) private var modelContext
    
    @State private var showingAddWeightSheet = false
    @State private var showingAddAllergySheet = false
    @State private var showingAddHealthSheet = false
    @State private var showingAddFoodSheet = false
    @State private var showingAddActivitySheet = false
    
    @State private var selectedWeightEntry: WeightEntry?

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                PetDetailHeaderView(pet: pet)
                
                weightSection
                allergySection
                healthSection
                foodAndActivitySection
                
            }
            .padding()
        }
        .background(Color.bgGray)
        .navigationTitle(pet.name)
        .navigationBarTitleDisplayMode(.inline)
        
        .sheet(isPresented: $showingAddWeightSheet) {
            AddWeightView(pet: pet)
                .presentationDetents([.medium])
        }
        .sheet(isPresented: $showingAddAllergySheet) {
            AddAllergyView(pet: pet)
                .presentationDetents([.medium])
        }
        .sheet(isPresented: $showingAddHealthSheet) {
            AddHealthRecordView(pet: pet)
                .presentationDetents([.medium])
        }
        .sheet(isPresented: $showingAddFoodSheet) {
            AddFoodView(pet: pet)
                .presentationDetents([.medium])
        }
        .sheet(isPresented: $showingAddActivitySheet) {
            AddActivityView(pet: pet)
                .presentationDetents([.medium])
        }
    }
    
    private func deleteItem<T: PersistentModel>(_ item: T) {
        withAnimation {
            modelContext.delete(item)
        }
    }
}

extension DetailPetView {
    
    private var weightSection: some View {
        let weights = (pet.weightEntries ?? []).sorted { $0.date > $1.date }
        
        return DashboardCard(title: "Weight Tracking", icon: "scalemass.fill") {
            AddButton(title: "Add Weight Record") { showingAddWeightSheet = true }
            
            if !weights.isEmpty {
                WeightChartView(pet: pet)
                    .frame(height: 180)
                    .padding(.vertical)
            }
            
            if weights.isEmpty {
                EmptyStateText(text: "No weight data yet.")
            } else {
                VStack(spacing: 12) {
                    ForEach(weights.prefix(5)) { entry in
                        Button {
                            selectedWeightEntry = entry
                        } label: {
                            HStack {
                                Text(entry.date, format: .dateTime.day().month().year())
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Spacer()
                                Text("\(String(format: "%.1f", entry.weightInKg)) kg")
                                    .font(.headline)
                                    .foregroundStyle(Color.accentPurple)
                            }
                            .padding()
                            .background(Color.bgGray)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                        .contextMenu {
                            Button("Delete", systemImage: "trash", role: .destructive) {
                                deleteItem(entry)
                            }
                        }
                    }
                }
            }
        }
    }
    private var allergySection: some View {
        let allergies = pet.allergyNotes
        
        return DashboardCard(title: "Allergies", icon: "exclamationmark.shield.fill") {
            AddButton(title: "Add Allergy Note") { showingAddAllergySheet = true }
            
            if allergies.isEmpty {
                EmptyStateText(text: "No allergies recorded.")
            } else {
                VStack(spacing: 12) {
                    ForEach(allergies) { note in
                        HStack(alignment: .top) {
                            VStack(alignment: .leading) {
                                Text(note.allergen).font(.headline)
                                Text("Reaction: \(note.reaction)")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(note.severity.rawValue)
                                .font(.caption.bold())
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(note.severity == .severe ? Color.red.opacity(0.1) : Color.green.opacity(0.1))
                                .foregroundStyle(note.severity == .severe ? .red : .green)
                                .clipShape(Capsule())
                        }
                        .padding()
                        .background(Color.bgGray)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .contextMenu {
                            Button("Delete", systemImage: "trash", role: .destructive) {
                                deleteItem(note)
                            }
                        }
                    }
                }
            }
        }
    }
    private var healthSection: some View {
        let healthRecords = (pet.healthRecords).sorted { $0.date > $1.date }
        
        return DashboardCard(title: "Health Report", icon: "cross.case.fill") {
            AddButton(title: "Add Health Record") { showingAddHealthSheet = true }
            
            if healthRecords.isEmpty {
                EmptyStateText(text: "There is no health record.")
            } else {
                VStack(spacing: 12) {
                    ForEach(healthRecords) { record in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(record.recordType.rawValue)
                                    .font(.headline)
                                    .foregroundStyle(record.recordType == .vaccination ? .blue : .primary)
                                Text(record.notes)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text(record.date, format: .dateTime.day().month())
                                    .font(.caption)
                                if let nextDate = record.nextDueDate {
                                    Text("Next: \(nextDate.formatted(.dateTime.day().month()))")
                                        .font(.caption2.bold())
                                        .foregroundStyle(.orange)
                                }
                            }
                        }
                        .padding()
                        .background(Color.bgGray)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .contextMenu {
                            Button("Delete", systemImage: "trash", role: .destructive) {
                                deleteItem(record)
                            }
                        }
                    }
                }
            }
        }
    }
    private var foodAndActivitySection: some View {
        let foodLogs = (pet.foodLogs ?? []).sorted { $0.date > $1.date }
        let activityLogs = (pet.activityLogs ?? []).sorted { $0.date > $1.date }
        
        return HStack(alignment: .top, spacing: 16) {
            // Beslenme
            CompactCard(title: "Nutrition", icon: "fork.knife", color: .orange) {
                if foodLogs.isEmpty {
                    Text("-").font(.largeTitle).frame(maxWidth: .infinity)
                } else {
                    let last = foodLogs.first!
                    VStack(alignment: .leading) {
                        Text(last.foodName).bold().lineLimit(1)
                        Text(last.amount).font(.caption).foregroundStyle(.secondary)
                        Text(last.date, style: .time).font(.caption2).foregroundStyle(.gray)
                    }
                }
                
                Button("Add") { showingAddFoodSheet = true }
                    .buttonStyle(.bordered)
                    .controlSize(.mini)
                    .frame(maxWidth: .infinity)
            }
            
            CompactCard(title: "Activity", icon: "figure.walk", color: .green) {
                if activityLogs.isEmpty {
                    Text("-").font(.largeTitle).frame(maxWidth: .infinity)
                } else {
                    let last = activityLogs.first!
                    VStack(alignment: .leading) {
                        Text(last.activityType).bold().lineLimit(1)
                        Text("\(last.durationInMinutes) min").font(.caption).foregroundStyle(.secondary)
                        Text(last.date, style: .time).font(.caption2).foregroundStyle(.gray)
                    }
                }
                
                Button("Add") { showingAddActivitySheet = true }
                    .buttonStyle(.bordered)
                    .controlSize(.mini)
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

struct DashboardCard<Content: View>: View {
    let title: String
    let icon: String
    @ViewBuilder let content: Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: icon).foregroundStyle(Color.accentPurple)
                Text(title).font(.headline)
                Spacer()
            }
            content
        }
        .padding(20)
        .background(Color.cardWhite)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color.black.opacity(0.03), radius: 10, x: 0, y: 5)
    }
}

struct CompactCard<Content: View>: View {
    let title: String
    let icon: String
    let color: Color
    @ViewBuilder let content: Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon).foregroundStyle(color)
                Text(title).font(.subheadline.bold())
                Spacer()
            }
            content
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.cardWhite)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.03), radius: 8, y: 4)
    }
}

struct AddButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title).font(.subheadline.bold())
                Spacer()
                Image(systemName: "plus")
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
            .background(Color.pastelLilac.opacity(0.5))
            .foregroundStyle(Color.accentPurple)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}
struct BadgeView: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.caption2.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color.bgGray)
            .foregroundStyle(.secondary)
            .clipShape(Capsule())
    }
}

struct EmptyStateText: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.subheadline)
            .foregroundStyle(.secondary.opacity(0.7))
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.vertical, 10)
    }
}

struct DetailPetView_Previews: PreviewProvider {
    
    static var previews: some View {
        let samplePet = Pet( name: "Buddy",
                             breed: "Golden Retriever",
                             gender: .boy, birthDate: Calendar.current.date(byAdding: .year, value: -3, to: Date()) ?? .now, petType: .dog )
        
        return DetailPetView(pet: samplePet)
            .modelContainer(for: [ Pet.self,
                                   WeightEntry.self,
                                   ActivityLog.self,
                                   FoodLog.self,
                                   HealthRecord.self,
                                   AllergyNote.self ],
                            inMemory: true)
    }
}

