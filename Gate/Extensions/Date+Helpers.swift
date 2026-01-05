//
//  Date+Helpers.swift
//  Gate
//
//  Extensions to make working with dates easier.
//  Adds helpers for minute-of-day and day-of-week calculations.
//

import Foundation

extension Date {
    // MARK: - Calendar Components
    
    /// The current calendar (respects user's locale/timezone)
    private var calendar: Calendar { Calendar.current }
    
    /// Day of week (1 = Sunday, 2 = Monday, ..., 7 = Saturday)
    var dayOfWeek: Int {
        calendar.component(.weekday, from: self)
    }
    
    /// Minutes since midnight (0-1439)
    /// Example: 7:30 PM = 19*60 + 30 = 1170
    var minuteOfDay: Int {
        let hour = calendar.component(.hour, from: self)
        let minute = calendar.component(.minute, from: self)
        return hour * 60 + minute
    }
    
    // MARK: - Date Construction
    
    /// Creates a date for today at a specific minute-of-day
    /// - Parameter minute: Minutes from midnight (0-1439)
    /// - Returns: Date object for that time today
    func todayAt(minuteOfDay minute: Int) -> Date {
        let hour = minute / 60
        let min = minute % 60
        return calendar.date(
            bySettingHour: hour,
            minute: min,
            second: 0,
            of: self
        ) ?? self
    }
    
    /// Start of the current day (midnight)
    var startOfDay: Date {
        calendar.startOfDay(for: self)
    }
    
    /// End of the current day (23:59:59)
    var endOfDay: Date {
        var components = DateComponents()
        components.day = 1
        components.second = -1
        return calendar.date(byAdding: components, to: startOfDay) ?? self
    }
    
    // MARK: - Formatting
    
    /// Formats as time only (e.g., "7:30 PM")
    var timeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: self)
    }
    
    /// Formats as countdown string (e.g., "5:30" for 5 min 30 sec)
    static func countdownString(from seconds: TimeInterval) -> String {
        let totalSeconds = Int(max(0, seconds))
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let secs = totalSeconds % 60
        
        if hours > 0 {
            return String(format: "%d:%02d:%02d", hours, minutes, secs)
        } else {
            return String(format: "%d:%02d", minutes, secs)
        }
    }
}

