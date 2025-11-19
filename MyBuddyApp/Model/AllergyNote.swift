//
//  AllergyNote.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import Foundation
import SwiftData

@Model
final class AllergyNote {
    
    var allergen: String
    var reaction: String
    var severity: SeverityType
    var pet: Pet?
    
    init(allergen: String, reaction: String, severity: SeverityType) {
        self.allergen = allergen
        self.reaction = reaction
        self.severity = severity
    }
}

