import SwiftUI
import WidgetKit

struct AstrolabeWidgetEntry: TimelineEntry {
    let date: Date
    let prayerName: String
    let prayerTime: Date
    let medicationName: String
    let medicationDose: String
    let progress: Double
}

struct AstrolabeTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> AstrolabeWidgetEntry {
        AstrolabeWidgetEntry(
            date: Date(),
            prayerName: "الظهر",
            prayerTime: Date().addingTimeInterval(3600),
            medicationName: "كونكور",
            medicationDose: "5mg",
            progress: 0.65
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (AstrolabeWidgetEntry) -> Void) {
        completion(placeholder(in: context))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<AstrolabeWidgetEntry>) -> Void) {
        let entry = AstrolabeWidgetEntry(
            date: Date(),
            prayerName: "الظهر",
            prayerTime: Date().addingTimeInterval(2400),
            medicationName: "كونكور",
            medicationDose: "5mg",
            progress: 0.45
        )
        // تحديث كل 15 دقيقة
        let nextUpdate = Date().addingTimeInterval(15 * 60)
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
}

public struct AstrolabeLockScreenWidget: Widget {
    public init() {}

    public var body: some WidgetConfiguration {
        StaticConfiguration(
            kind: "AstrolabeLockScreenWidget",
            provider: AstrolabeTimelineProvider()
        ) { entry in
            AstrolabeLockScreenEntryView(entry: entry)
        }
        .configurationDisplayName("الإسطرلاب والمواقيت")
        .description("متابعة مواقيت الصلاة وأقواس الإسطرلاب والأدوية مباشرة من شاشة القفل.")
        .supportedFamilies([
            .accessoryCircular,
            .accessoryRectangular,
            .accessoryInline
        ])
    }
}

struct AstrolabeLockScreenEntryView: View {
    @Environment(\.widgetFamily) var family
    let entry: AstrolabeWidgetEntry

    var body: some View {
        switch family {
        case .accessoryCircular:
            // 1. الودجت الدائري (قوس الإسطرلاب ومؤشر النجم)
            Gauge(value: entry.progress, in: 0...1) {
                Image(systemName: "sparkle")
                    .font(.system(size: 10))
            } currentValueLabel: {
                VStack(spacing: -2) {
                    Text(entry.prayerName)
                        .font(.system(size: 9, weight: .bold))
                }
            }
            .gaugeStyle(.accessoryCircularCapacity)

        case .accessoryRectangular:
            // 2. الودجت المستطيل (تفاصيل الصلاة والدواء القادم)
            VStack(alignment: .leading, spacing: 3) {
                HStack {
                    Image(systemName: "sun.dust.fill")
                    Text("\(entry.prayerName) • \(entry.prayerTime, style: .time)")
                        .fontWeight(.bold)
                }
                .font(.system(size: 12))

                HStack {
                    Image(systemName: "pills")
                    Text("\(entry.medicationName) \(entry.medicationDose)")
                }
                .font(.system(size: 10))
                .foregroundColor(.secondary)

                ProgressView(value: entry.progress)
            }

        case .accessoryInline:
            // 3. السطر المدمج أعلى الساعة
            ViewThatFits {
                Text("🕌 \(entry.prayerName) \(entry.prayerTime, style: .time) • 💊 \(entry.medicationName)")
                Text("🕌 \(entry.prayerName) \(entry.prayerTime, style: .time)")
            }

        default:
            EmptyView()
        }
    }
}
