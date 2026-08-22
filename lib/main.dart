import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:workmanager/workmanager.dart';
import 'core/services/background_sync_service.dart';
import 'data/database/app_database.dart';
import 'features/astrolabe/presentation/screens/astrolabe_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // تهيئة Workmanager لمهام الخلفية
  await Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: false,
  );

  // تسجيل المهمة الدورية (Periodic Task) كل 6 ساعات
  await Workmanager().registerPeriodicTask(
    "astrolabe_periodic_sync",
    kDailyCelestialSyncTask,
    frequency: const Duration(hours: 6),
    constraints: Constraints(
      networkType: NetworkType.not_required,
      requiresBatteryNotLow: true,
    ),
    existingWorkPolicy: ExistingWorkPolicy.keep,
  );

  runApp(const AstrolabeApp());
}

class AstrolabeApp extends StatelessWidget {
  const AstrolabeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final db = AppDatabase();

    return MaterialApp(
      title: 'Astrolabe OS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E17),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
          secondary: Color(0xFF38BDF8),
          surface: Color(0xFF121826),
        ),
      ),
      home: AstrolabeDashboardScreen(db: db),
    );
  }
}
