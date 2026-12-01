import Foundation

/// Parses the ISO 8601 date-times that Dart's `DateTime.toIso8601String()` returns:
/// with a time zone for a UTC `DateTime` (`2026-11-23T10:00:00.123456Z`), or without
/// one for a local `DateTime` (`2026-11-23T10:00:00.123456`). A date-time without a
/// time zone is read in the device time zone, as on Android. Fractional seconds are
/// optional.
enum RetenoDateParser {
    private static let zonedFormatters = [
        makeFormatter([.withInternetDateTime, .withFractionalSeconds]),
        makeFormatter([.withInternetDateTime]),
    ]

    /// `ISO8601DateFormatter` ignores trailing text when no time zone is expected,
    /// so a date-time without a time zone is matched as a whole first.
    private static let localDateTimePattern = #"^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(\.\d+)?$"#

    /// Returns `nil` if `string` is not an ISO 8601 date-time.
    static func date(from string: String) -> Date? {
        for formatter in zonedFormatters {
            if let date = formatter.date(from: string) {
                return date
            }
        }

        guard string.range(of: localDateTimePattern, options: .regularExpression) != nil else {
            return nil
        }
        var options: ISO8601DateFormatter.Options = [.withFullDate, .withTime, .withColonSeparatorInTime]
        if string.contains(".") {
            options.insert(.withFractionalSeconds)
        }
        // Created per call: a shared formatter keeps the time zone it started with.
        let formatter = makeFormatter(options)
        formatter.timeZone = .autoupdatingCurrent
        return formatter.date(from: string)
    }

    private static func makeFormatter(_ options: ISO8601DateFormatter.Options) -> ISO8601DateFormatter {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = options
        return formatter
    }
}
