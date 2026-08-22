import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum DeliveryStage {
  submitted,
  preparing,
  outForDelivery,
  delivered,
}

class DeliveryTrackingScreen extends StatelessWidget {
  final String orderReference;
  final String pharmacyName;
  final String estimatedArrival;
  final String trackingUrl;
  final DeliveryStage currentStage;
  final List<String> medications;
  final String courierName;
  final String courierPhone;

  const DeliveryTrackingScreen({
    super.key,
    this.orderReference = 'ORD-2026-NAH-9921',
    this.pharmacyName = 'صيدلية النهدي - فرع الروضة',
    this.estimatedArrival = 'اليوم • خلال 35 دقيقة',
    this.trackingUrl = 'https://track.nahdi.sa/live/9921',
    this.currentStage = DeliveryStage.outForDelivery,
    this.medications = const ['كونكور 5mg (Concor)', 'ليبيتور 20mg (Lipitor)'],
    this.courierName = 'أحمد السالم',
    this.courierPhone = '+966551234567',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFFD4AF37), size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'تتبع شحنة الأدوية',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _buildOrderHeaderCard(),
          const SizedBox(height: 16),
          _buildTrackingTimelineCard(),
          const SizedBox(height: 16),
          if (currentStage == DeliveryStage.outForDelivery) ...[
            _buildCourierCard(context),
            const SizedBox(height: 16),
          ],
          _buildMedicationsCard(),
          const SizedBox(height: 24),
          _buildLiveTrackingButton(context),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildOrderHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF121826),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4AF37).withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.local_shipping, color: Color(0xFFD4AF37), size: 20),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pharmacyName,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      Text(
                        'رقم الطلب: $orderReference',
                        style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF10B981).withOpacity(0.4)),
                ),
                child: const Text(
                  'وصفتي',
                  style: TextStyle(color: Color(0xFF10B981), fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const Divider(color: Color(0xFF1E293B), height: 24),
          Row(
            children: [
              const Icon(Icons.access_time_filled, color: Color(0xFF38BDF8), size: 16),
              const SizedBox(width: 8),
              const Text('موعد الوصول المتوقع:', style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8))),
              const Spacer(),
              Text(
                estimatedArrival,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF38BDF8)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingTimelineCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF121826),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'مراحل توصيل الطلب',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          _buildTimelineStep(
            title: 'تم اعتماد الوصفة وتأكيد الطلب',
            subtitle: 'تمت مطابقة رمز OTP وصرف الوصفة بنجاح',
            isCompleted: true,
            isActive: false,
            isLast: false,
          ),
          _buildTimelineStep(
            title: 'تجهيز وتغليف الأدوية',
            subtitle: 'قام الصيدلي بمراجعة وتجهيز العبوات المطلوبة',
            isCompleted: currentStage.index >= DeliveryStage.preparing.index,
            isActive: currentStage == DeliveryStage.preparing,
            isLast: false,
          ),
          _buildTimelineStep(
            title: 'الشحنة في الطريق مع المندوب',
            subtitle: 'المندوب متوجه حالياً إلى موقعك المحدد',
            isCompleted: currentStage.index >= DeliveryStage.outForDelivery.index,
            isActive: currentStage == DeliveryStage.outForDelivery,
            isLast: false,
          ),
          _buildTimelineStep(
            title: 'تم التسليم وتحديث المخزون',
            subtitle: 'استلام الأدوية وإدراجها بجدول العلاجات اليومي',
            isCompleted: currentStage == DeliveryStage.delivered,
            isActive: currentStage == DeliveryStage.delivered,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep({
    required String title,
    required String subtitle,
    required bool isCompleted,
    required bool isActive,
    required bool isLast,
  }) {
    Color indicatorColor = const Color(0xFF334155);
    if (isActive) indicatorColor = const Color(0xFFD4AF37);
    if (isCompleted && !isActive) indicatorColor = const Color(0xFF10B981);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: indicatorColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: indicatorColor, width: 2),
                ),
                child: Center(
                  child: isActive
                      ? Container(width: 8, height: 8, decoration: BoxDecoration(color: indicatorColor, shape: BoxShape.circle))
                      : Icon(isCompleted ? Icons.check : Icons.circle, size: 12, color: indicatorColor),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isCompleted ? const Color(0xFF10B981).withOpacity(0.5) : const Color(0xFF1E293B),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isActive || isCompleted ? FontWeight.bold : FontWeight.normal,
                      color: isActive ? const Color(0xFFD4AF37) : (isCompleted ? Colors.white : const Color(0xFF64748B)),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourierCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF121826),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF38BDF8).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF38BDF8).withOpacity(0.15),
            radius: 20,
            child: const Icon(Icons.person, color: Color(0xFF38BDF8)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(courierName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
                const Text('مندوب توصيل الصيدلية', style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
              ],
            ),
          ),
          IconButton(
            onPressed: () => HapticFeedback.selectionClick(),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.phone, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF121826),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('الأدوية داخل الشحنة', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 10),
          ...medications.map(
            (med) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  const Icon(Icons.medication_liquid, color: Color(0xFFD4AF37), size: 16),
                  const SizedBox(width: 8),
                  Text(med, style: const TextStyle(fontSize: 12, color: Color(0xFFE2E8F0))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveTrackingButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.map_outlined, size: 18),
        label: const Text('فتح الخريطة وتتبع المندوب المباشر', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD4AF37),
          foregroundColor: const Color(0xFF0A0E17),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        onPressed: () {
          HapticFeedback.mediumImpact();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: const Color(0xFF121826),
              content: Text('جارٍ الانتقال للرابط المباشر: $trackingUrl', style: const TextStyle(color: Color(0xFFD4AF37))),
            ),
          );
        },
      ),
    );
  }
}
