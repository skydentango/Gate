//
//  RuntimeState.swift
//  Gate
//
//  Transient state that tracks active earning sessions and unlock periods.
//  Saved separately from config since it changes frequently.
//

import Foundation

/// Runtime state for active sessions
struct RuntimeState: Codable, Equatable {
    /// When the current unlock period ends (nil = not unlocked)
    var unlockEnd: Date?
    
    /// When the current earning session ends (nil = not earning)
    var earningEnd: Date?
    
    // MARK: - Default
    
    /// Fresh state with nothing active
    static let `default` = RuntimeState(
        unlockEnd: nil,
        earningEnd: nil
    )
    
    // MARK: - Computed Properties
    
    /// Whether user is currently in an earning session
    var isEarning: Bool {
        guard let end = earningEnd else { return false }
        return end > Date()
    }
    
    /// Whether apps are currently unlocked
    var isUnlocked: Bool {
        guard let end = unlockEnd else { return false }
        return end > Date()
    }
    
    /// Seconds remaining in earning session (0 if not earning)
    var earningSecondsRemaining: TimeInterval {
        guard let end = earningEnd else { return 0 }
        return max(0, end.timeIntervalSince(Date()))
    }
    
    /// Seconds remaining in unlock period (0 if not unlocked)
    var unlockSecondsRemaining: TimeInterval {
        guard let end = unlockEnd else { return 0 }
        return max(0, end.timeIntervalSince(Date()))
    }
    
    // MARK: - Mutations
    
    /// Start an earning session
    mutating func startEarning(durationMinutes: Int) {
        earningEnd = Date().addingTimeInterval(TimeInterval(durationMinutes * 60))
    }
    
    /// Cancel earning session
    mutating func cancelEarning() {
        earningEnd = nil
    }
    
    /// Start unlock period, optionally capped by a maximum end time
    mutating func startUnlock(durationMinutes: Int, cappedBy maxEnd: Date? = nil) {
        var end = Date().addingTimeInterval(TimeInterval(durationMinutes * 60))
        
        // Cap at window end if provided
        if let maxEnd = maxEnd, end > maxEnd {
            end = maxEnd
        }
        
        unlockEnd = end
        earningEnd = nil  // Clear earning since we're now unlocked
    }
    
    /// End unlock early
    mutating func endUnlockEarly() {
        unlockEnd = nil
    }
    
    /// Clear all active sessions (reset)
    mutating func clearAll() {
        unlockEnd = nil
        earningEnd = nil
    }
}

