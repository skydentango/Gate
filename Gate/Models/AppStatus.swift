//
//  AppStatus.swift
//  Gate
//
//  The possible states our app can be in.
//  This is the "state machine" that drives everything.
//

import Foundation

/// The current status of app restrictions
enum AppStatus: Equatable {
    /// Outside any schedule window - apps are blocked
    case blockedOutsideWindow
    
    /// Inside a window but earn is required - apps blocked until user earns
    case lockedInWindow
    
    /// User is currently in an earning session
    /// - Parameter remaining: seconds left in the earn timer
    case earning(remaining: TimeInterval)
    
    /// Apps are unlocked (either earned or no restrictions)
    /// - Parameter remaining: seconds until lock resumes (nil = no limit)
    case unlocked(remaining: TimeInterval?)
    
    // MARK: - Computed Properties
    
    /// Whether restricted apps should currently be blocked
    var shouldBlock: Bool {
        switch self {
        case .blockedOutsideWindow, .lockedInWindow, .earning:
            return true
        case .unlocked:
            return false
        }
    }
    
    /// Human-readable description for the UI
    var displayTitle: String {
        switch self {
        case .blockedOutsideWindow:
            return "Blocked"
        case .lockedInWindow:
            return "Locked"
        case .earning:
            return "Earning..."
        case .unlocked:
            return "Unlocked"
        }
    }
}

