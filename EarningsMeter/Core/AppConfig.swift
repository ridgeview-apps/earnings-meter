import Foundation
import Shared

struct AppConfig {

    let contactUsEmail: String
    let appStoreProductUrl: URL
    let appGroupName: String

    var submitAppReviewURL: URL {
        guard var urlComponents = URLComponents(string: appStoreProductUrl.absoluteString) else {
            return appStoreProductUrl
        }
        urlComponents.queryItems = [.init(name: "action", value: "write-review")]
        return urlComponents.url ?? appStoreProductUrl
    }
}
extension AppConfig {

    static let main: AppConfig = {
        let config = Bundle.main.infoPlistConfig(forKey: "appConfig")

        let appGroupName = config["appGroupName"]
        guard let sharedTargetDefaults = UserDefaults(suiteName: appGroupName) else {
            fatalError("Unable to load UserDefaults for app group name \(appGroupName)")
        }

        return AppConfig(
            contactUsEmail: config["contactUsEmail"],
            appStoreProductUrl: config[url: "appStoreProductUrl"],
            appGroupName: appGroupName
        )
    }()
}


extension UserDefaults {

    @MainActor static let sharedTargetStorage: UserDefaults = {
        #if DEBUG
            if let seed = UITestLaunch.configuration?.scenario.seed {
                let defaults = UserDefaults.emptiedUITestSuite(named: "UITests")
                seed.write(to: defaults)
                return defaults
            }
        #endif
        let appGroupName = AppConfig.main.appGroupName
        guard let sharedTargetDefaults = UserDefaults(suiteName: appGroupName) else {
            fatalError("Unable to load UserDefaults for app group name \(appGroupName)")
        }
        return sharedTargetDefaults
    }()
}
