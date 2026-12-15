import Foundation
import Observation

// MARK: - Language Models

/// Supported UI languages in PianoFlow.
enum ResolvedLanguage: String, CaseIterable, Identifiable, Codable, Sendable {
    case en
    case de

    var id: String { rawValue }

    var nativeName: String {
        switch self {
        case .en: return "English"
        case .de: return "Deutsch"
        }
    }

    static func from(preferredLanguages: [String]) -> ResolvedLanguage {
        for raw in preferredLanguages {
            let prefix = raw
                .trimmingCharacters(in: .whitespacesAndNewlines)
                .lowercased()
                .split(whereSeparator: { $0 == "-" || $0 == "_" })
                .first
                .map(String.init) ?? ""
            switch prefix {
            case "de": return .de
            case "en": return .en
            default: continue
            }
        }
        return .en
    }
}

/// User-selectable app language setting (auto-detect macOS language or pin EN/DE).
enum AppLanguage: String, CaseIterable, Identifiable, Codable, Sendable {
    case system
    case en
    case de

    var id: String { rawValue }

    var resolved: ResolvedLanguage {
        switch self {
        case .system:
            return ResolvedLanguage.from(preferredLanguages: Locale.preferredLanguages)
        case .en:
            return .en
        case .de:
            return .de
        }
    }

    var displayName: String {
        switch self {
        case .system:
            let detected = resolved.nativeName
            return L10n.t("System (\(detected))", de: "System (\(detected))")
        case .en:
            return ResolvedLanguage.en.nativeName
        case .de:
            return ResolvedLanguage.de.nativeName
        }
    }
}

// MARK: - Observable Store

/// Thread-safe, SwiftUI-observable language store persisted in `UserDefaults`.
final class AppLocalization: Observable, @unchecked Sendable {
    static let shared = AppLocalization()
    static let defaultsKey = "appLanguage"

    private let registrar = ObservationRegistrar()
    private let lock = NSLock()
    private var _selection: AppLanguage

    init(initial: AppLanguage? = nil) {
        self._selection = initial ?? Self.loadStoredSelection()
    }

    private static func loadStoredSelection() -> AppLanguage {
        if let env = ProcessInfo.processInfo.environment["PF_LANG"]?.lowercased(),
           let parsed = AppLanguage(rawValue: env) {
            return parsed
        }
        if let raw = UserDefaults.standard.string(forKey: defaultsKey),
           let parsed = AppLanguage(rawValue: raw) {
            return parsed
        }
        return .system
    }

    var selection: AppLanguage {
        get {
            registrar.access(self, keyPath: \.selection)
            lock.lock()
            defer { lock.unlock() }
            return _selection
        }
        set {
            registrar.withMutation(of: self, keyPath: \.selection) {
                lock.lock()
                _selection = newValue
                lock.unlock()
                UserDefaults.standard.set(newValue.rawValue, forKey: Self.defaultsKey)
            }
        }
    }

    var resolved: ResolvedLanguage {
        selection.resolved
    }
}

// MARK: - Translation Helper

enum L10n {
    static var language: ResolvedLanguage {
        AppLocalization.shared.resolved
    }

    static var isGerman: Bool {
        language == .de
    }

    static func t(_ en: String, de: String) -> String {
        language == .de ? de : en
    }
}
