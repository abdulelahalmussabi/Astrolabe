import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/math/astrolabe_stereographic.dart';
import '../../../../core/math/astronomical_prayer_engine.dart';
import '../../../../core/parsers/wasfaty_sms_parser.dart';
import '../widgets/astrolabe_canvas_painter.dart';

class AstrolabeDashboardScreen extends StatefulWidget {
  const AstrolabeDashboardScreen({super.key});

  @override
  State<AstrolabeDashboardScreen> createState() => _AstrolabeDashboardScreenState();
}

class _AstrolabeDashboardScreenState extends State<AstrolabeDashboardScreen> {
  // Default Observer Location: Riyadh, Saudi Arabia
  final double latitude = 24.7136;
  final double longitude = 46.6753;
  final double timeZoneOffset = 3.0;

  late DateTime currentTime;
  late PrayerTimesResult prayerTimes;
  late Map<String, double> sunPos;

  final TextEditingController _smsController = TextEditingController();
  ParsedWasfatySms? _parsedSms;

  @override
  void initState() {
    super.initState();
    currentTime = DateTime.now().toUtc();
    _recalculateAstronomicalData();
  }

  void _recalculateAstronomicalData() {
    prayerTimes = AstronomicalPrayerEngine.calculatePrayerTimes(
      dateUtc: currentTime,
      latitude: latitude,
      longitude: longitude,
      timeZoneOffsetHours: timeZoneOffset,
    );

    sunPos = AstronomicalPrayerEngine.getCurrentSunPosition(
      dateTimeUtc: currentTime,
      latitude: latitude,
      longitude: longitude,
    );
  }

  void _parseWasfatySms() {
    final text = _smsController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _parsedSms = WasfatySmsParser.parse(text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('hh:mm a');

    return Scaffold(
      backgroundColor: const Color(0xFF090D16),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.stars, color: Color(0xFFD4AF37)),
            const SizedBox(width: 8),
            const Text(
              'ASTROLABE OS',
              style: TextStyle(
                color: Color(0xFFF8FAFC),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.4)),
              ),
              child: const Text(
                'RIYADH 24.71°N',
                style: TextStyle(color: Color(0xFFD4AF37), fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAlignment.start,
          children: [
            // MODULE A: Stereographic Astrolabe Plate & Solar Watch
            Center(
              child: Column(
                children: [
                  SizedBox(
                    width: 280,
                    height: 280,
                    child: CustomPaint(
                      painter: AstrolabeCanvasPainter(
                        sunAltitude: sunPos['altitude']!,
                        sunAzimuth: sunPos['azimuth']!,
                        observerLatitude: latitude,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Solar Altitude: ${sunPos['altitude']!.toStringAsFixed(1)}°  |  Azimuth: ${sunPos['azimuth']!.toStringAsFixed(1)}°',
                    style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // MODULE B: Islamic Worship & Prayer Schedules
            _buildSectionHeader('ISLAMIC WORSHIP DISPATCHER', Icons.access_time),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.6,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                _buildPrayerTile('FAJR', timeFormat.format(prayerTimes.fajr), Icons.wb_twilight),
                _buildPrayerTile('SUNRISE', timeFormat.format(prayerTimes.sunrise), Icons.wb_sunny_outlined),
                _buildPrayerTile('DHUHR', timeFormat.format(prayerTimes.dhuhr), Icons.wb_sunny),
                _buildPrayerTile('ASR', timeFormat.format(prayerTimes.asr), Icons.WbSunnyOutlined),
                _buildPrayerTile('MAGHRIB', timeFormat.format(prayerTimes.maghrib), Icons.nights_stay_outlined),
                _buildPrayerTile('ISHA', timeFormat.format(prayerTimes.isha), Icons.nights_stay),
              ],
            ),

            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF334155)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAlignment.start,
                    children: [
                      const Text('Qiyam & Last Third', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11)),
                      Text(
                        'Midnight: ${timeFormat.format(prayerTimes.midnight)} | Last 1/3: ${timeFormat.format(prayerTimes.lastThirdOfNight)}',
                        style: const TextStyle(color: Color(0xFFE2E8F0), fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const Icon(Icons.brightness_3, color: Color(0xFFF59E0B)),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // MODULE C: Circadian Health & Movement Tracker
            _buildSectionHeader('CIRCADIAN HEALTH & MOVEMENT', Icons.favorite_border),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildHealthCard(
                    'Step Target',
                    '7,420 / 10,000',
                    'Sun-Synchronized Walk Prompt Active',
                    Icons.directions_walk,
                    const Color(0xFF10B981),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildHealthCard(
                    'Medication Stock',
                    '2 Refills Remaining',
                    'Metformin 500mg (Taken 2:00 PM)',
                    Icons.medication_outlined,
                    const Color(0xFF3B82F6),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // MODULE D: Wasfaty Prescription Parser Gateway
            _buildSectionHeader('WASFATY E-PRESCRIPTION GATEWAY', Icons.qr_code_scanner),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF334155)),
              ),
              child: Column(
                crossAlignment: CrossAlignment.start,
                children: [
                  const Text(
                    'Wasfaty SMS Parser Engine',
                    style: TextStyle(color: Color(0xFFF8FAFC), fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _smsController,
                    maxLines: 3,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Paste Saudi Wasfaty SMS (e.g. تم إصدار وصفتك برقم 2026984712 كود التحقق: 4829 من مركز الملز)...',
                      hintStyle: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
                      filled: true,
                      fillColor: const Color(0xFF0F172A),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _parseWasfatySms,
                    icon: const Icon(Icons.document_scanner),
                    label: const Text('Parse Wasfaty SMS Token'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD4AF37),
                      foregroundColor: const Color(0xFF0F172A),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (_parsedSms != null) ...[
                    const Divider(color: Color(0xFF334155), height: 24),
                    _buildParsedResultTile('RX Reference Number', _parsedSms!.prescriptionNumber),
                    _buildParsedResultTile('Verification OTP', _parsedSms!.verificationCode ?? 'N/A'),
                    _buildParsedResultTile('Clinic / Health Center', _parsedSms!.providerName ?? 'N/A'),
                    _buildParsedResultTile('Wasfaty Portal URL', _parsedSms!.webUrl ?? 'N/A'),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFD4AF37), size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFFF8FAFC),
            fontSize: 13,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }

  Widget _buildPrayerTile(String name, String time, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xFFD4AF37), size: 18),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 10, fontWeight: FontWeight.bold)),
          Text(time, style: const TextStyle(color: Color(0xFFF8FAFC), fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildHealthCard(String title, String value, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Column(
        crossAlignment: CrossAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 6),
              Text(title, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11)),
            ],
          ),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(color: Color(0xFF64748B), fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildParsedResultTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
          Text(value, style: const TextStyle(color: Color(0xFF38BDF8), fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
