//
//  PetDetailHeaderView.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI
import SwiftData

struct PetDetailHeaderView: View {
    @Bindable var pet: Pet
    var body: some View {
        HStack(spacing: 20) {
            
            if let photoData = pet.photoData, let uiImage = UIImage(data: photoData) {
                Image(uiImage: uiImage)
                    .resizable().scaledToFill()
                    .frame(width: 90, height: 90).clipShape(Circle()).shadow(radius: 4)
            } else {
                ZStack {
                    Circle().fill(Color.pastelLilac)
                    Image(systemName: "pawprint.fill").font(.largeTitle).foregroundStyle(.white)
                }.frame(width: 90, height: 90)
            }
            
            
            VStack(alignment: .leading, spacing: 6) {
                Text(pet.name).font(.title).fontWeight(.bold)
                Text(pet.breed).foregroundStyle(.secondary)
                HStack {
                    BadgeView(text: "\(pet.age) Age")
                    BadgeView(text: pet.petType.rawValue)
                }
            }
            Spacer()
        }
        .padding()
        .background(Color.cardWhite)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: Color.black.opacity(0.04), radius: 8, y: 4)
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
    
    return PetDetailHeaderView(pet: samplePet)
        .modelContainer(for: [
            Pet.self
        ], inMemory: true)
}
