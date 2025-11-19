//
//  PetListView.swift
//  MyBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData

struct PetListView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \Pet.name) private var pets: [Pet]
    @State private var showingAddPetSheet = false
    
    var body: some View {
        
        NavigationStack {
            Group {
                if pets.isEmpty {
                    ContentUnavailableView("No Pets Available.",
                                           systemImage: "pawprint.circle",
                                           description: Text("Add a new pet to get started."))
                    
                }
                else {
                    List{
                        ForEach(pets) { pet in
                            NavigationLink(destination: DetailPetView(pet: pet)) {
                                PetListRow(pet: pet)
                            }
                        }
                        .onDelete(perform: deletePets)
                    }
                }
            }
            .navigationTitle("My Pets")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button{
                        showingAddPetSheet = true
                    } label: {
                        Label("Add", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddPetSheet) {
                AddPetView()
            }
        }
        
    }
    private func deletePets(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(pets[index])
            }
        }
    }
}
struct PetListRow: View {
    
    let pet: Pet
    
    var body: some View {
        
        HStack {
            if let photoData = pet.photoData, let uiImage = UIImage(data: photoData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
            } else {
                Image(systemName: "pawprint.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .foregroundStyle(.gray.opacity(0.4))
                    .clipShape(Circle())
                    .overlay {
                        Circle().stroke(Color.gray, lineWidth: 1)
                    }
            }
            VStack(alignment: .leading) {
                Text(pet.name)
                    .font(.headline)
                Text(pet.breed)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(pet.gender.rawValue)
                    .font(.caption).italic()
                    .foregroundStyle(.secondary)
                Text("\(pet.birthDate.formatted(date: .abbreviated, time: .omitted)) (\(pet.age) age)")
                    .font(.caption).italic()
                    .foregroundStyle(.secondary)
            }
            
        }
        .padding(.vertical, 5)
        
    }
}


#Preview {
    PetListView()
        .modelContainer(for: [Pet.self], inMemory: true)
}
