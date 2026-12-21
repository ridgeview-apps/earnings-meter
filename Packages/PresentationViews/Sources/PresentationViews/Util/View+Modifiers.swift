import SwiftUI

extension EnvironmentValues {
    @Entry var appAnimationsEnabled = true
}

public extension View {

    func appAnimationsEnabled(_ enabled: Bool) -> some View {
        self
            .environment(\.appAnimationsEnabled, enabled)
            .transaction { transaction in
                guard !enabled else { return }
                transaction.animation = nil
                transaction.disablesAnimations = true
            }
    }

    func shrinkableSingleLine(minimumScaleFactor: CGFloat = 0.5) -> some View {
        self.lineLimit(1)
            .minimumScaleFactor(minimumScaleFactor)
    }

    func instrumentLabel(_ textStyle: Font.TextStyle = .subheadline) -> some View {
        self.textCase(.uppercase)
            .font(.system(textStyle, weight: .semibold))
            .tracking(1)
    }

    func roundedBorder(
        _ color: Color,
        cornerRadius: CGFloat = 4,
        lineWidth: CGFloat = 1
    ) -> some View {
        self.cornerRadius(cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(color, lineWidth: lineWidth)
            )
    }
}

// SwiftUI's `TextField` has no clear button. Adapted from: https://stackoverflow.com/questions/58200555/swiftui-add-clearbutton-to-textfield
public struct TextFieldClearButton: ViewModifier {
    @Binding var text: String

    public init(text: Binding<String>) {
        self._text = text
    }

    public func body(content: Content) -> some View {
        HStack {
            content
            Spacer()
            if !text.isEmpty {
                // `onTapGesture` (not `Button`): a `Button` didn't work inside a `Form`.
                Image(systemName: "multiply.circle.fill")
                    .foregroundColor(.secondary)
                    .opacity(text == "" ? 0 : 1)
                    .onTapGesture { self.text = "" }
            }
        }
    }
}

public extension View {
    func showsClearButtonWhileEditing(_ text: Binding<String>) -> some View {
        self.modifier(TextFieldClearButton(text: text))
    }
}


public extension View {
    func styledPreview() -> some View {
        Font.registerCustomFonts()
        return self
    }
}
