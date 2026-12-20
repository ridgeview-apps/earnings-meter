import DataStores
import PresentationViews
import Models
import WidgetKit

struct MeterTimeLineProvider: TimelineProvider {
    typealias Entry = MeterTimeLineEntry

    let userDefaults: UserDefaults?

    private var meterSettings: MeterSettings {
        userDefaults?.userPreferences?.meterSettings ?? .placeholder
    }

    func placeholder(in context: Context) -> MeterTimeLineEntry {
        return .placeholder
    }
    func getSnapshot(in context: Context, completion: @escaping (MeterTimeLineEntry) -> Void) {
        let snapshotEntry: MeterTimeLineEntry
        if context.isPreview {
            snapshotEntry = .placeholder
        } else {
            snapshotEntry = makeTimeLineEntry(at: .now)
        }
        completion(snapshotEntry)
    }

    // WidgetKit limits how often it asks for a timeline, not how many entries one holds.
    // See: https://developer.apple.com/documentation/widgetkit/keeping-a-widget-up-to-date
    func getTimeline(in context: Context, completion: @escaping (Timeline<MeterTimeLineEntry>) -> Void) {
        var entries: [MeterTimeLineEntry] = []
        let now = Date.now
        entries.append(makeTimeLineEntry(at: now))
        let thirtySeconds = 30
        let firstScheduledEntry = now.roundedUp(toNearestSeconds: thirtySeconds)
        let fifteenMinutes = 15 * 60
        stride(from: 0, through: fifteenMinutes, by: thirtySeconds).forEach {
            if let readingTimestamp = Calendar.current.date(byAdding: .second, value: $0, to: firstScheduledEntry) {
                let scheduledEntry = makeTimeLineEntry(at: readingTimestamp)
                entries.append(scheduledEntry)
            }
        }

        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }

    private func makeTimeLineEntry(at date: Date) -> MeterTimeLineEntry {
        let calculator = MeterCalculator(meterSettings: meterSettings, calendar: .current)
        let reading = calculator.dailyReading(at: date)

        return MeterTimeLineEntry(
            date: date,
            reading: reading,
            meterSettings: meterSettings
        )
    }
}

struct MeterTimeLineEntry: TimelineEntry {
    let date: Date
    let reading: MeterReading
    let meterSettings: MeterSettings

    static let placeholder = MeterTimeLineEntry(
        date: .now,
        reading: .placeholder,
        meterSettings: .placeholder
    )

}

private extension MeterReading {
    static let placeholder = MeterReading.working(amountEarned: 25, progress: 0.25)
}

private extension MeterSettings {
    static let placeholder = MeterSettings(
        rate: .init(amount: 100, type: .daily),
        startTime: .init(hour: 9, minute: 0),
        endTime: .init(hour: 5, minute: 0),
        runAtWeekends: true
    )
}

private extension Date {
    func roundedUp(toNearestSeconds numberOfSeconds: Int) -> Date {
        let roundedTimeInterval = (timeIntervalSinceReferenceDate / TimeInterval(numberOfSeconds)).rounded(.up) * TimeInterval(numberOfSeconds)
        return Date(timeIntervalSinceReferenceDate: roundedTimeInterval)
    }
}
