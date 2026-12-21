import Testing
import Models
import ModelStubs

@testable import PresentationViews

struct MeterSettingsInputFormTests {
    @Test
    func inputForm_welcomeMode() {
        let form = MeterSettingsInputForm.welcomeMode()
        let rateAmountTextField = form.rateAmountFieldText
        #expect(rateAmountTextField.isEmpty)
        #expect(!form.isValid)
    }

    @Test
    func inputForm_updateMode() {
        let form = MeterSettingsInputForm.updateMode(with: ModelStubs.dayTime_0900_to_1700())
        let rateAmountTextField = form.rateAmountFieldText
        #expect(!rateAmountTextField.isEmpty)
    }

    @Test
    func inputForm_becomesValid_whenNumericAmountIsEntered() {
        var form = MeterSettingsInputForm.welcomeMode()
        let isInitiallyValid = form.isValid
        form.rateAmountFieldText = "400"
        let isNowValid = form.isValid
        #expect(!isInitiallyValid)
        #expect(isNowValid)
    }

    @Test
    func inputForm_remainsInvalid_whenNonNumericAmountIsEntered() {
        var form = MeterSettingsInputForm.welcomeMode()
        let isInitiallyValid = form.isValid
        form.rateAmountFieldText = "NON_NUMERIC_AMOUNT"
        let isNowValid = form.isValid
        #expect(!isInitiallyValid)
        #expect(!isNowValid)
    }

    @Test
    func inputForm_remainsInvalid_whenStartAndEndTimesAreTheSame() {
        var form = MeterSettingsInputForm.welcomeMode()
        form.rateAmountFieldText = "400"
        form.endTime = form.startTime
        #expect(!form.hasValidWorkingHours)
        #expect(!form.isValid)
    }

    @Test
    func inputForm_allowsOvernightShift_whenEndTimeIsBeforeStartTime() throws {
        var form = MeterSettingsInputForm.welcomeMode()
        form.rateAmountFieldText = "400"
        let overnightStart = form.calendar.date(
            bySettingHour: 22,
            minute: 0,
            second: 0,
            of: form.startTime
        )
        let overnightEnd = form.calendar.date(
            bySettingHour: 6,
            minute: 0,
            second: 0,
            of: form.endTime
        )
        form.startTime = try #require(overnightStart)
        form.endTime = try #require(overnightEnd)
        #expect(form.hasOvernightWorkingHours)
        #expect(form.hasValidWorkingHours)
        #expect(form.isValid)
    }
}
