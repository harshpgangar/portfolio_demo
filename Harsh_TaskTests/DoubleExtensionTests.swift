import XCTest
@testable import Harsh_Task

class DoubleExtensionTests: XCTestCase {
    func testFormatToINRLakhs_Positive() {
        XCTAssertEqual(1000.0.formatToINRLakhs(), "\u{20B9}1,000")
        XCTAssertEqual(100000.0.formatToINRLakhs(), "\u{20B9}1,00,000")
        XCTAssertEqual(12345678.0.formatToINRLakhs(), "\u{20B9}1,23,45,678")
    }

    func testFormatToINRLakhs_Negative() {
        XCTAssertEqual((-1000.0).formatToINRLakhs(), "-\u{20B9}1,000")
        XCTAssertEqual((-100000.0).formatToINRLakhs(), "-\u{20B9}1,00,000")
        XCTAssertEqual((-12345678.0).formatToINRLakhs(), "-\u{20B9}1,23,45,678")
    }

    func testFormatToINRLakhs_Zero() {
        XCTAssertEqual(0.0.formatToINRLakhs(), "\u{20B9}0")
    }

    func testFormatToINRLakhs_Fractional() {
        XCTAssertEqual(1234.56.formatToINRLakhs(), "\u{20B9}1,234.56")
        XCTAssertEqual((-1234.56).formatToINRLakhs(), "-\u{20B9}1,234.56")
    }
    
    func testFormatToINRLakhs_IntNos() {
        XCTAssertEqual(100.formatToINRLakhs(), "\u{20B9}100")
    }
}
