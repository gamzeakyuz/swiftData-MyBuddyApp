//
//  Type.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import Foundation

enum PetType: String, Codable, CaseIterable {
    case dog = "Dog"
    case cat = "Cat"
    case fish = "Fish"
    case bird = "Bird"
    case other = "Other"
    
    var id: String { self.rawValue }
}
enum PetGender: String, Codable, CaseIterable {
    case girl = "Girl"
    case boy = "Boy"
    case unknown = "Unknown"
}
enum HealthRecordType: String, Codable, CaseIterable {
    case vaccination = "Vaccination"
    case vetVisit = "Vet Visit"
    case medication = "Medicine"
    case operation = "Surgery"
    case other = "Other"
    
    var id: String { self.rawValue }
}
enum SeverityType: String, Codable, CaseIterable {
    case mild = "Mild"
    case moderate = "Moderate"
    case severe = "Severe"
    
    var id: String { self.rawValue }
}
