import Flutter
import UIKit
import ActivityKit
import BackgroundTasks

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    private var currentActivity: Activity<AstrolabeLiveActivityAttributes>?
    private let celestialTaskId = "com.astrolabe.os.daily_celestial_sync"

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // تسجيل مهمة تحديث المواقيت والأدوية في الخلفية
        BGTaskScheduler.shared.register(forTaskWithIdentifier: celestialTaskId, using: nil) { task in
            self.handleCelestialSyncTask(task: task as! BGAppRefreshTask)
        }

        let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
        let channel = FlutterMethodChannel(name: "com.astrolabe.os/live_activity", binaryMessenger: controller.binaryMessenger)

        channel.setMethodCallHandler { [weak self] (call, result) in
            switch call.method {
            case "startLiveActivity":
                if let args = call.arguments as? [String: Any] {
                    self?.startAstrolabeActivity(data: args)
                    result(true)
                } else {
                    result(false)
                }
            case "updateLiveActivity":
                if let args = call.arguments as? [String: Any] {
                    self?.updateAstrolabeActivity(data: args)
                    result(true)
                } else {
                    result(false)
                }
            case "endLiveActivity":
                self?.endAstrolabeActivity()
                result(true)
            default:
                result(FlutterMethodNotImplemented)
            }
        }

        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    private func handleCelestialSyncTask(task: BGAppRefreshTask) {
        // جدولة التشغيل التالي تلقائياً
        scheduleNextCelestialSync()

        task.expirationHandler = {
            task.setTaskCompleted(success: false)
        }

        // إشعار محرك Flutter لبدء المزامنة
        let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
        let channel = FlutterMethodChannel(name: "com.astrolabe.os/background_sync", binaryMessenger: controller.binaryMessenger)

        channel.invokeMethod("performBackgroundSync", arguments: nil) { result in
            task.setTaskCompleted(success: result is Bool ? (result as! Bool) : true)
        }
    }

    public func scheduleNextCelestialSync() {
        let request = BGAppRefreshTaskRequest(identifier: celestialTaskId)
        // جدولة المزامنة القادمة بعد 6 ساعات (أو عند منتصف الليل)
        request.earliestBeginDate = Date(timeIntervalSinceNow: 6 * 3600)
        do {
            try BGTaskScheduler.shared.submit(request)
        } catch {
            print("تعذر جدولة مهمة الخلفية: \(error.localizedDescription)")
        }
    }

    private func startAstrolabeActivity(data: [String: Any]) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }

        let attributes = AstrolabeLiveActivityAttributes(
            locationName: data["locationName"] as? String ?? "مكة المكرمة",
            hijriDateString: data["hijriDate"] as? String ?? "23 صفر 1448"
        )

        let targetEpoch = (data["nextPrayerEpoch"] as? Double) ?? Date().addingTimeInterval(3600).timeIntervalSince1970
        let contentState = AstrolabeLiveActivityAttributes.ContentState(
            nextPrayerName: data["prayerName"] as? String ?? "الظهر",
            nextPrayerTime: Date(timeIntervalSince1970: targetEpoch),
            prayerProgress: (data["progress"] as? Double) ?? 0.5,
            nextMedicationName: data["medName"] as? String ?? "كونكور",
            nextMedicationDose: data["medDose"] as? String ?? "5mg",
            isMedicationDue: (data["isMedDue"] as? Bool) ?? false
        )

        do {
            currentActivity = try Activity.request(
                attributes: attributes,
                content: .init(state: contentState, staleDate: nil)
            )
        } catch {
            print("خطأ في تشغيل النشاط المباشر: \(error.localizedDescription)")
        }
    }

    private func updateAstrolabeActivity(data: [String: Any]) {
        let targetEpoch = (data["nextPrayerEpoch"] as? Double) ?? Date().addingTimeInterval(3600).timeIntervalSince1970
        let updatedState = AstrolabeLiveActivityAttributes.ContentState(
            nextPrayerName: data["prayerName"] as? String ?? "العصر",
            nextPrayerTime: Date(timeIntervalSince1970: targetEpoch),
            prayerProgress: (data["progress"] as? Double) ?? 0.2,
            nextMedicationName: data["medName"] as? String ?? "كونكور",
            nextMedicationDose: data["medDose"] as? String ?? "5mg",
            isMedicationDue: (data["isMedDue"] as? Bool) ?? false
        )

        Task {
            await currentActivity?.update(ActivityContent(state: updatedState, staleDate: nil))
        }
    }

    private func endAstrolabeActivity() {
        Task {
            await currentActivity?.end(dismissalPolicy: .immediate)
        }
    }
}
