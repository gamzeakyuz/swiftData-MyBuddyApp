//
//  HealthRecord.swift
//  PatiBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import Foundation
import SwiftData

@Model
final class HealthRecord {
    
    @Attribute(.unique) var id: UUID = UUID()
    var date: Date
    var recordType: HealthRecordType
    var notes: String
    var nextDueDate: Date?
    var pet: Pet?
    
    init(date: Date, recordType: HealthRecordType, notes: String, nextDueDate: Date? = nil) {
        self.id = UUID()
        self.date = date
        self.recordType = recordType
        self.notes = notes
        self.nextDueDate = nextDueDate
    }
}

