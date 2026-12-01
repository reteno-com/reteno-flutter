import Foundation

/// Reads Reteno push payloads without trapping on unexpected key or value types.
enum RetenoPushPayload {
    static let interactionIdKey = "es_interaction_id"

    /// `es_interaction_id` as a string, or `nil` if it is missing or has an unsupported type.
    static func interactionId(_ value: Any?) -> String? {
        switch value {
        case let id as String:
            return id
        case let id as NSNumber:
            return id.stringValue
        default:
            return nil
        }
    }

    /// `userInfo` keyed by strings for the Flutter channel. Non-string keys are skipped.
    static func flutterPayload(from userInfo: [AnyHashable: Any]) -> [String: Any?] {
        var payload = [String: Any?]()
        for (key, value) in userInfo {
            if let key = key.base as? String {
                payload[key] = value
            }
        }
        return payload
    }
}
