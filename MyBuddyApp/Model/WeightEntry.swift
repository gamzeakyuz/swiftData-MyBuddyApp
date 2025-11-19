//
//  WeightEntry.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import Foundation
import SwiftData

@Model
final class WeightEntry {
    var date: Date
    var weightInKg: Double
    var pet: Pet?
    
    init(date: Date, weightInKg: Double) {
        self.date = date
        self.weightInKg = weightInKg
    }
}
