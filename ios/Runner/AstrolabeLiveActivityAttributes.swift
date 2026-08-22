import ActivityKit
import Foundation

public struct AstrolabeLiveActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // بيانات الصلاة القادمة
        public var nextPrayerName: String
        public var nextPrayerTime: Date
        public var prayerProgress: Double // من 0.0 إلى 1.0 لتمثيل حركة القوس الشمسي
        
        // بيانات الدواء القادم
        public var nextMedicationName: String
        public var nextMedicationDose: String
        public var isMedicationDue: Bool
        
        public init(
            nextPrayerName: String,
            nextPrayerTime: Date,
            prayerProgress: Double,
            nextMedicationName: String,
            nextMedicationDose: String,
            isMedicationDue: Bool
        ) {
            self.nextPrayerName = nextPrayerName
            self.nextPrayerTime = nextPrayerTime
            self.prayerProgress = prayerProgress
            self.nextMedicationName = nextMedicationName
            self.nextMedicationDose = nextMedicationDose
            self.isMedicationDue = isMedicationDue
        }
    }

    // المعطيات الثابتة للنشاط
    public var locationName: String
    public var hijriDateString: String

    public init(locationName: String, hijriDateString: String) {
        self.locationName = locationName
        self.hijriDateString = hijriDateString
    }
}
