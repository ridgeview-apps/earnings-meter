import Shared
import XCTest

class UITestCase: XCTestCase {

    override func setUpWithError() throws {
        try super.setUpWithError()
        continueAfterFailure = false
    }
    @MainActor
    func launchApp<Scenario>(with configuration: UITestLaunchConfiguration<Scenario>) throws -> XCUIApplication {
        let app = XCUIApplication()
        app.launchEnvironment.merge(try configuration.launchEnvironment()) { _, new in new }
        prepareForLaunch(app)
        app.launch()
        return app
    }

    /// Called just before `launchApp(with:)` launches the app. Override to add launch arguments.
    @MainActor
    func prepareForLaunch(_ app: XCUIApplication) {}
}
