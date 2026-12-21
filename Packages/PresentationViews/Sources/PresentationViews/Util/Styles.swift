import SwiftUI

public extension Color {

    static func assetCatalogColor(named colorName: String) -> Color {
        Color("Colors/\(colorName)", bundle: .module)
    }

    static let softRed = assetCatalogColor(named: "softRed")
    static let translucentSoftRed = assetCatalogColor(named: "translucentSoftRed")
    static let strongRed = assetCatalogColor(named: "strongRed")
    static let lightGrey = assetCatalogColor(named: "lightGrey")
    static let adaptiveLightGrey = assetCatalogColor(named: "adaptiveLightGrey")
    static let darkGrey1 = Color.rgb(62, 62, 62)


    private static func rgb(_ red: Double, _ green: Double, _ blue: Double) -> Color {
        Color(
            red: red / 255.0,
            green: green / 255.0,
            blue: blue / 255.0
        )
    }
}

public extension Font {

    static func digitFont(size: CGFloat) -> Font {
        Font.custom("Digital-7Mono", size: size, relativeTo: .title)
    }

    static func registerCustomFonts() {
        do {
            try registerFont(named: "digital-7-mono")
        } catch {
            print("Error registering fonts")
        }
    }

    enum FontError: Swift.Error {
        case failedToRegisterFont
    }

    private static func registerFont(named name: String, in bundle: Bundle = .module) throws {
        guard let asset = NSDataAsset(name: "Fonts/\(name)", bundle: bundle) else {
            throw FontError.failedToRegisterFont
        }
        let fontURL = FileManager.default.temporaryDirectory.appendingPathComponent("\(name).ttf")
        try asset.data.write(to: fontURL, options: .atomic)
        var error: Unmanaged<CFError>?
        guard CTFontManagerRegisterFontsForURL(fontURL as CFURL, .process, &error) else {
            throw FontError.failedToRegisterFont
        }
    }
}
