//
//  Pet.swift
//  MyBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import Foundation
import SwiftData

@Model
final class Pet {
    @Attribute(.unique)
    var id: UUID
    var name: String
    var breed: String
    var gender: PetGender
    var birthDate: Date
    var petType: PetType
    
    @Attribute(.externalStorage) var photoData: Data?
    
    @Relationship(deleteRule: .cascade, inverse: \WeightEntry.pet)
    var weightEntries: [WeightEntry]? = []
    
    @Relationship(deleteRule: .cascade, inverse: \ActivityLog.pet)
    var activityLogs: [ActivityLog]? = []
    
    @Relationship(deleteRule: .cascade, inverse: \FoodLog.pet)
    var foodLogs: [FoodLog]? = []
    
    @Relationship(deleteRule: .cascade, inverse: \HealthRecord.pet)
    var healthRecords: [HealthRecord] = []
    
    @Relationship(deleteRule: .cascade, inverse: \AllergyNote.pet)
    var allergyNotes: [AllergyNote] = []
    
    
    init(name: String, breed: String, gender: PetGender, birthDate: Date, petType: PetType, photoData: Data? = nil) {
        self.id = UUID()
        self.name = name
        self.breed = breed
        self.gender = gender
        self.birthDate = birthDate
        self.petType = petType
        self.photoData = photoData
    }
    
    var age: Int {
        Calendar.current.dateComponents([.year], from: birthDate, to: Date()).year ?? 0
    }
}
