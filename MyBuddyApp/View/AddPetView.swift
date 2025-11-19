//
//  AddPetView.swift
//  MyBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData
import PhotosUI

struct AddPetView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var breed: String = ""
    @State private var birthDate: Date = .now
    @State private var petType: PetType = .dog
    @State private var petGender: PetGender = .unknown
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var photoData: Data?
    
    
    
    var body: some View {
        NavigationStack {
            Form{
                Section("Photo"){
                    PhotosPicker(selection: $selectedPhotoItem, matching: .images, photoLibrary: .shared()) {
                        HStack {
                            if let photoData = photoData, let uiImage = UIImage(data: photoData) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 80, height: 80)
                                    .clipShape(Circle())
                            } else {
                                Image(systemName: "pawprint.circle.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 80, height: 80)
                                    .foregroundStyle(.gray.opacity(0.6))
                            }
                            Text(photoData == nil ? "Select Photo" : "Change Photo")
                        }
                    }
                    .onChange(of: selectedPhotoItem) { _ ,newValue in
                        Task {
                            if let data = try? await newValue?.loadTransferable(type: Data.self) {
                                self.photoData = data
                            }
                        }
                    }
                }
                Section("Basic Information") {
                    TextField("Pet Name", text: $name)
                    TextField("Breed", text: $breed)
                    DatePicker("Birthday", selection: $birthDate, displayedComponents: .date)
                    Picker("Gender", selection: $petGender) {
                        ForEach(PetGender.allCases, id: \.self) { gender in
                            Text(gender.rawValue).tag(gender)
                        }
                    }
                    Picker("Type", selection: $petType) {
                        ForEach(PetType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                }
            }
            .navigationTitle("New Pets")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction){
                    Button("Close") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        savePet()
                        dismiss()
                    }
                }
            }
        }
    }
    private func savePet() {
        let newPet = Pet(name: name,
                         breed: breed,
                         gender: petGender,
                         birthDate: birthDate,
                         petType: petType)
        newPet.photoData = photoData
        modelContext.insert(newPet)
    }
}


struct AddPetView_Previews: PreviewProvider {
    static var previews: some View {
        AddPetView()
            .modelContainer(for: [Pet.self], inMemory: true)
    }
}
