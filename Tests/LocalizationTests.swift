import XCTest
@testable import UnzipDict

final class LocalizationTests: XCTestCase {
    func testBothLanguagesCoverTheSameKeysAndFormats() throws {
        let en = L10n.catalog(for: "en-US")
        let zh = L10n.catalog(for: "zh-Hans-CN")
        XCTAssertEqual(Set(en.keys), Set(zh.keys))
        XCTAssertEqual(en["menu.quit"], "Quit")
        XCTAssertEqual(zh["menu.quit"], "退出")
        XCTAssertEqual(L10n.catalog(for: "fr"), en)
        let format = try NSRegularExpression(pattern: "%(?:@|lld)")
        func arguments(in value: String) -> [String] {
            format.matches(in: value, range: NSRange(value.startIndex..., in: value))
                .compactMap { Range($0.range, in: value).map { String(value[$0]) } }
        }
        for (key, text) in en {
            let translated = try XCTUnwrap(zh[key])
            XCTAssertFalse(text.isEmpty || translated.isEmpty, key)
            XCTAssertEqual(arguments(in: text), arguments(in: translated), key)
        }
    }

    func testArchiveNameAndAttemptAreRenderedAsData() {
        let message = L10n.text("log.extracted", "fixture-%@.7z", 3)
        XCTAssertTrue(message.contains("fixture-%@.7z"))
        XCTAssertTrue(message.contains("3"))
    }
}
