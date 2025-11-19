//
//  ActivityLog.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import Foundation
import SwiftData

@Model
final class ActivityLog {
    
    var date: Date
    var activityType: String
    var durationInMinutes: Int
    var notes: String?
    var pet: Pet?
    
    init(date: Date, activityType: String, durationInMinutes: Int, notes: String? = nil) {
        self.date = date
        self.activityType = activityType
        self.durationInMinutes = durationInMinutes
        self.notes = notes
    }
}

