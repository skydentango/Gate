//
//  LocalStore.swift
//  Gate
//
//  Handles saving and loading data to UserDefaults.
//  Uses Codable to convert structs to/from JSON automatically.
//

import Foundation

/// Manages local persistence using UserDefaults
final class LocalStore {
    // MARK: - Singleton
    
    /// Shared instance (use this throughout the app)
    static let shared = LocalStore()
    
    /// Private init prevents creating other instances
    private init() {}
    
    // MARK: - Storage Keys
    
    /// Keys for UserDefaults
    private enum Keys {
        static let appConfig = "gate.appConfig"
        static let runtimeState = "gate.runtimeState"
    }
    
    // MARK: - Encoder/Decoder
    
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    // MARK: - App Config
    
    /// Load saved configuration (or return default)
    func loadConfig() -> AppConfig {
        guard let data = UserDefaults.standard.data(forKey: Keys.appConfig),
              let config = try? decoder.decode(AppConfig.self, from: data) else {
            return AppConfig.default
        }
        return config
    }
    
    /// Save configuration
    func saveConfig(_ config: AppConfig) {
        if let data = try? encoder.encode(config) {
            UserDefaults.standard.set(data, forKey: Keys.appConfig)
        }
    }
    
    // MARK: - Runtime State
    
    /// Load saved runtime state (or return default)
    func loadRuntimeState() -> RuntimeState {
        guard let data = UserDefaults.standard.data(forKey: Keys.runtimeState),
              let state = try? decoder.decode(RuntimeState.self, from: data) else {
            return RuntimeState.default
        }
        return state
    }
    
    /// Save runtime state
    func saveRuntimeState(_ state: RuntimeState) {
        if let data = try? encoder.encode(state) {
            UserDefaults.standard.set(data, forKey: Keys.runtimeState)
        }
    }
    
    // MARK: - Convenience
    
    /// Clear all saved data (reset app)
    func clearAll() {
        UserDefaults.standard.removeObject(forKey: Keys.appConfig)
        UserDefaults.standard.removeObject(forKey: Keys.runtimeState)
    }
}

