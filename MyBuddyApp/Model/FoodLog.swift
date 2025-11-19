//
//  FoodLog.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import Foundation
import SwiftData

@Model
final class FoodLog {
    
    var date: Date
    var foodName: String
    var amount: String
    var isWater: Bool = false
    var pet: Pet?
    
    init(date: Date, foodName: String, amount: String, isWater: Bool = false) {
        self.date = date
        self.foodName = foodName
        self.amount = amount
        self.isWater = isWater
    }
}
