import Foundation
import Testing
@testable import Kaskas

struct BreakPostponeModeTests {
    @Test func missingOrUnknownModeKeepsEveryPostponeOption() throws {
        for json in ["{}", "{\"breakPostponeMode\":\"someday\"}"] {
            let config = try JSONDecoder().decode(FocusConfiguration.self, from: Data(json.utf8))
            #expect(config.breakPostponeMode == .flexible)
        }
    }
}
