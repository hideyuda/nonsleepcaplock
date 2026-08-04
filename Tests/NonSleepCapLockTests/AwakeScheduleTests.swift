import Foundation
import XCTest
@testable import NonSleepCapLock

final class AwakeScheduleTests: XCTestCase {
    func testDurationDeadlineSupportsMinutesAndHours() throws {
        let now = Date(timeIntervalSince1970: 1_000)

        XCTAssertEqual(
            try XCTUnwrap(AwakeSchedule.deadline(after: 45, unit: .minutes, now: now)),
            now.addingTimeInterval(45 * 60)
        )
        XCTAssertEqual(
            try XCTUnwrap(AwakeSchedule.deadline(after: 3, unit: .hours, now: now)),
            now.addingTimeInterval(3 * 3_600)
        )
    }

    func testDurationRejectsZeroAndUnreasonablyLongValues() {
        let now = Date(timeIntervalSince1970: 1_000)

        XCTAssertNil(AwakeSchedule.deadline(after: 0, unit: .minutes, now: now))
        XCTAssertNil(AwakeSchedule.deadline(after: 169, unit: .hours, now: now))
    }

    func testFutureTimeUsesToday() throws {
        let calendar = utcCalendar()
        let now = try date(year: 2026, month: 7, day: 27, hour: 10, minute: 0)
        let selected = try date(year: 2001, month: 1, day: 1, hour: 18, minute: 30)

        XCTAssertEqual(
            AwakeSchedule.nextDeadline(
                matching: selected,
                now: now,
                calendar: calendar
            ),
            try date(year: 2026, month: 7, day: 27, hour: 18, minute: 30)
        )
    }

    func testPastTimeRollsOverToTomorrow() throws {
        let calendar = utcCalendar()
        let now = try date(year: 2026, month: 7, day: 27, hour: 18, minute: 31)
        let selected = try date(year: 2001, month: 1, day: 1, hour: 18, minute: 30)

        XCTAssertEqual(
            AwakeSchedule.nextDeadline(
                matching: selected,
                now: now,
                calendar: calendar
            ),
            try date(year: 2026, month: 7, day: 28, hour: 18, minute: 30)
        )
    }

    private func utcCalendar() -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        return calendar
    }

    private func date(
        year: Int,
        month: Int,
        day: Int,
        hour: Int,
        minute: Int
    ) throws -> Date {
        try XCTUnwrap(utcCalendar().date(from: DateComponents(
            year: year,
            month: month,
            day: day,
            hour: hour,
            minute: minute
        )))
    }
}
