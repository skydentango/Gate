//
//  AppConfig.swift
//  Gate
//
//  The user's configuration settings.
//  This gets saved to UserDefaults so it persists between app launches.
//

import Foundation

/// User configuration for Gate
struct AppConfig: Codable, Equatable {
    /// Whether schedule-based restrictions are enabled
    var scheduleEnabled: Bool
    
    /// Whether earn-to-unlock is required
    var earnEnabled: Bool
    
    /// Minutes user must focus to earn unlock
    var earnRequiredMinutes: Int
    
    /// Minutes apps stay unlocked after earning
    var unlockMinutes: Int
    
    /// Configured time windows when apps can be accessed
    var windows: [ScheduleWindow]
    
    // MARK: - Default Values
    
    /// Default configuration for new users
    static let `default` = AppConfig(
        scheduleEnabled: false,
        earnEnabled: false,
        earnRequiredMinutes: 25,  // Pomodoro-style default
        unlockMinutes: 15,
        windows: []
    )
    
    // MARK: - Computed Properties
    
    /// Whether any restrictions are active
    var hasAnyRestrictions: Bool {
        scheduleEnabled || earnEnabled
    }
    
    /// Summary text for current configuration
    var summaryText: String {
        if !hasAnyRestrictions {
            return "No restrictions active"
        }
        
        var parts: [String] = []
        
        if scheduleEnabled {
            parts.append("\(windows.count) schedule window\(windows.count == 1 ? "" : "s")")
        }
        
        if earnEnabled {
            parts.append("Earn \(earnRequiredMinutes)min → Unlock \(unlockMinutes)min")
        }
        
        return parts.joined(separator: " • ")
    }
}

