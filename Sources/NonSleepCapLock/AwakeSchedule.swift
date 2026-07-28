import Foundation

enum AwakeDurationUnit: Int, CaseIterable {
    case minutes
    case hours

    func timeInterval(for amount: Int) -> TimeInterval {
        let secondsPerUnit: TimeInterval = self == .minutes ? 60 : 3_600
        return TimeInterval(amount) * secondsPerUnit
    }
}

enum AwakeSchedule {
    static let minimumAmount = 1
    static let maximumMinutes = 10_080
    static let maximumHours = 168

    static func deadline(
        after amount: Int,
        unit: AwakeDurationUnit,
        now: Date = Date()
    ) -> Date? {
        let maximum = unit == .minutes ? maximumMinutes : maximumHours
        guard (minimumAmount...maximum).contains(amount) else { return nil }
        return now.addingTimeInterval(unit.timeInterval(for: amount))
    }

    /// Returns the next occurrence of the selected hour and minute. Selecting
    /// the current or an earlier time means tomorrow.
    static func nextDeadline(
        matching selectedTime: Date,
        now: Date = Date(),
        calendar: Calendar = .current
    ) -> Date? {
        let components = calendar.dateComponents(
            [.hour, .minute],
            from: selectedTime
        )
        guard let today = calendar.date(
            bySettingHour: components.hour ?? 0,
            minute: components.minute ?? 0,
            second: 0,
            of: now
        ) else {
            return nil
        }

        if today > now {
            return today
        }
        return calendar.date(byAdding: .day, value: 1, to: today)
    }
}
