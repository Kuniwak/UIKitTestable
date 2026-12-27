import XCTest
@testable import UIKitTestable
import UIKitAssertions



@MainActor
class DebugViewControllerTests: XCTestCase {
    func testPrint() {
        let expectation = self.expectation(description: "Awaiting debugViewController presentations")

        awaitAnyViewController(event: .viewDidAppear, on: self) { (viewController, _) in
            let spy = PrinterSpy()

            viewController.present(debugViewController(forWritingTo: spy), animated: false) {
                XCTAssertEqual(
                    spy.printed,
                    """
                    .didInit
                    .viewDidLoad
                    .viewWillAppear(animated: false)
                    .viewLayoutMarginsDidChange
                    .viewSafeAreaInsetsDidChange
                    .viewWillLayoutSubviews
                    .viewDidLayoutSubviews
                    .viewDidAppear(animated: false)
                    """
                )
                expectation.fulfill()
            }
        }

        self.waitForExpectations(timeout: 3.0)
    }
}