//
//  ScheduleWindow.swift
//  Gate
//
//  Represents a time window when restricted apps are allowed.
//  Example: "Every Monday and Wednesday, 7:00 PM to 8:30 PM"
//

import Foundation

/// A scheduled time window for app access
struct ScheduleWindow: Codable, Identifiable, Equatable {
    /// Unique identifier for this window
    let id: UUID
    
    /// Days of the week this window applies to
    /// Uses Calendar weekday format: 1 = Sunday, 2 = Monday, ..., 7 = Saturday
    var daysOfWeek: Set<Int>
    
    /// Start time as minutes from midnight (0-1439)
    /// Example: 7:00 PM = 19 * 60 = 1140
    var startMinuteOfDay: Int
    
    /// End time as minutes from midnight (0-1439)
    /// Example: 8:30 PM = 20 * 60 + 30 = 1230
    var endMinuteOfDay: Int
    
    // MARK: - Initialization
    
    init(
        id: UUID = UUID(),
        daysOfWeek: Set<Int> = [],
        startMinuteOfDay: Int = 0,
        endMinuteOfDay: Int = 0
    ) {
        self.id = id
        self.daysOfWeek = daysOfWeek
        self.startMinuteOfDay = startMinuteOfDay
        self.endMinuteOfDay = endMinuteOfDay
    }
    
    // MARK: - Convenience
    
    /// Formatted start time string (e.g., "7:00 PM")
    var startTimeString: String {
        minutesToTimeString(startMinuteOfDay)
    }
    
    /// Formatted end time string (e.g., "8:30 PM")
    var endTimeString: String {
        minutesToTimeString(endMinuteOfDay)
    }
    
    /// Converts minutes from midnight to a readable time string
    private func minutesToTimeString(_ minutes: Int) -> String {
        let hour = minutes / 60
        let minute = minutes % 60
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        
        var components = DateComponents()
        components.hour = hour
        components.minute = minute
        
        if let date = Calendar.current.date(from: components) {
            return formatter.string(from: date)
        }
        return "\(hour):\(String(format: "%02d", minute))"
    }
    
    /// Names of selected days (e.g., ["Mon", "Wed", "Fri"])
    var dayNames: [String] {
        let dayAbbreviations = ["", "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
        return daysOfWeek.sorted().compactMap { day in
            guard day >= 1 && day <= 7 else { return nil }
            return dayAbbreviations[day]
        }
    }
}

