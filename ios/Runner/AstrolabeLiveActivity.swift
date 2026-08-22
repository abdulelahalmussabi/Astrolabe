import ActivityKit
import SwiftUI
import WidgetKit

public struct AstrolabeLiveActivityWidget: Widget {
    public init() {}

    // لوحة الألوان الفلكية
    private let astroGold = Color(red: 0.83, green: 0.69, blue: 0.22)
    private let healthEmerald = Color(red: 0.06, green: 0.73, blue: 0.51)
    private let spaceDark = Color(red: 0.04, green: 0.05, blue: 0.09)

    public var body: some WidgetConfiguration {
        ActivityConfiguration(for: AstrolabeLiveActivityAttributes.self) { context in
            // ── عرض النشاط المباشر على شاشة القفل / StandBy ──
            LockScreenLiveActivityView(context: context, astroGold: astroGold, healthEmerald: healthEmerald)
                .activityBackgroundTint(spaceDark)
                .activitySystemActionForegroundColor(astroGold)
        } dynamicIsland: { context in
            // ── حالات الجزيرة التفاعلية (Dynamic Island) ──
            DynamicIsland {
                // الحالة الموسعة (Expanded State)
                DynamicIslandExpandedRegion(.leading) {
                    HStack(spacing: 8) {
                        Image(systemName: "sun.max.fill")
                            .foregroundColor(astroGold)
                            .font(.title2)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(context.state.nextPrayerName)
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            Text(context.attributes.locationName)
                                .font(.caption2)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.leading, 8)
                }

                DynamicIslandExpandedRegion(.trailing) {
                    VStack(alignment: .trailing, spacing: 2) {
                        Text(timerInterval: Date()...context.state.nextPrayerTime, countsDown: true)
                            .font(.system(.title3, design: .monospaced))
                            .fontWeight(.bold)
                            .foregroundColor(astroGold)
                        Text(context.state.nextPrayerTime, style: .time)
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                    .padding(.trailing, 8)
                }

                DynamicIslandExpandedRegion(.bottom) {
                    VStack(spacing: 8) {
                        // قوس تقدم الشمس ومقنطرات الإسطرلاب
                        ProgressView(value: context.state.prayerProgress)
                            .tint(astroGold)
                            .background(Color.white.opacity(0.1))
                            .scaleEffect(x: 1, y: 1.5, anchor: .center)
                            .clipShape(Capsule())

                        // بطاقة الدواء المدمجة
                        HStack {
                            Image(systemName: "pills.fill")
                                .foregroundColor(healthEmerald)
                            Text("\(context.state.nextMedicationName) (\(context.state.nextMedicationDose))")
                                .font(.caption)
                                .foregroundColor(.white)
                            Spacer()
                            Text(context.state.isMedicationDue ? "حان وقت الجرعة" : "بعد الصلاة")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(context.state.isMedicationDue ? .red : healthEmerald)
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.06))
                        .cornerRadius(8)
                    }
                    .padding(.horizontal, 8)
                }
            } compactLeading: {
                // الحالة المدمجة - اليسار
                HStack(spacing: 4) {
                    Image(systemName: "moon.stars.fill")
                        .foregroundColor(astroGold)
                        .font(.caption)
                    Text(context.state.nextPrayerName)
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            } compactTrailing: {
                // الحالة المدمجة - اليمين
                Text(timerInterval: Date()...context.state.nextPrayerTime, countsDown: true)
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundColor(astroGold)
                    .frame(maxWidth: 48)
            } minimal: {
                // الحالة الدنيا (أيقونة الإسطرلاب المصغرة)
                Image(systemName: "sparkles")
                    .foregroundColor(astroGold)
            }
        }
    }
}

// تصميم بطاقة النشاط المباشر لشاشة القفل
struct LockScreenLiveActivityView: View {
    let context: ActivityViewContext<AstrolabeLiveActivityAttributes>
    let astroGold: Color
    let healthEmerald: Color

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                HStack(spacing: 6) {
                    Circle()
                        .strokeBorder(astroGold, lineWidth: 1.5)
                        .frame(width: 20, height: 20)
                        .overlay(
                            Image(systemName: "sparkle")
                                .font(.system(size: 8))
                                .foregroundColor(astroGold)
                        )
                    Text("الإسطرلاب الفلكي")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(astroGold)
                }
                Spacer()
                Text(context.attributes.hijriDateString)
                    .font(.caption2)
                    .foregroundColor(.gray)
            }

            HStack(alignment: .center) {
                VStack(alignment: .leading) {
                    Text("صلاة \(context.state.nextPrayerName)")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    Text("الأذان عند \(context.state.nextPrayerTime, style: .time)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text(timerInterval: Date()...context.state.nextPrayerTime, countsDown: true)
                        .font(.system(.title2, design: .monospaced))
                        .fontWeight(.heavy)
                        .foregroundColor(astroGold)
                    Text("متبقي على الأذان")
                        .font(.system(size: 10))
                        .foregroundColor(.gray)
                }
            }

            // فاصل وشريط الدواء
            HStack {
                Image(systemName: "medication")
                    .foregroundColor(healthEmerald)
                Text("الجرعة القادمة: \(context.state.nextMedicationName)")
                    .font(.caption2)
                    .foregroundColor(.white)
                Spacer()
                Text(context.state.nextMedicationDose)
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(healthEmerald)
            }
            .padding(.top, 4)
        }
        .padding(16)
    }
}
