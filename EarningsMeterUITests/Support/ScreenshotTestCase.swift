import XCTest

/// Screenshots are numbered in the order they're captured, so App Store Connect shows them in that order.
class ScreenshotTestCase: UITestCase {

    private var captureCount = 0

    @MainActor
    override func prepareForLaunch(_ app: XCUIApplication) {
        setupSnapshot(app)
    }

    /// Captures `page` as "NN-`name`" once it has finished loading.
    @MainActor
    func capture(
        _ page: some Page,
        as name: String,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        page.rootElement.waitToExist(file: file, line: line)
        page.app.waitForLoadingToFinish(file: file, line: line)
        captureCount += 1
        snapshot(String(format: "%02d-%@", captureCount, name))
    }
}
