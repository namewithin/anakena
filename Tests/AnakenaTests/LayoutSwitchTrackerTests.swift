import XCTest
@testable import Anakena

final class LayoutSwitchTrackerTests: XCTestCase {
    func testDuplicateDoesNotConsumeOrExtendOwnSwitch() {
        var tracker = LayoutSwitchTracker()
        tracker.record(.en, now: 1)
        XCTAssertTrue(tracker.isOwnChange(.en, now: 1.1))
        XCTAssertTrue(tracker.isOwnChange(.en, now: 1.4))
        XCTAssertFalse(tracker.isOwnChange(.en, now: 1.5))
    }

    func testExternalChangeInvalidatesPendingSwitch() {
        var tracker = LayoutSwitchTracker()
        tracker.record(.uk, now: 1)
        XCTAssertTrue(tracker.isOwnChange(.uk, now: 1.1))
        XCTAssertFalse(tracker.isOwnChange(.en, now: 1.2))
        XCTAssertFalse(tracker.isOwnChange(.uk, now: 1.3))
    }
}
