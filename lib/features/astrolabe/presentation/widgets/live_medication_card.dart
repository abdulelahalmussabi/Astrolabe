import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../data/database/app_database.dart';

class LiveMedicationCard extends StatelessWidget {
  final AppDatabase db;

  const LiveMedicationCard({super.key, required this.db});

  void _confirmTakeDose(BuildContext context, UpcomingDoseItem item) async {
    await db.markDoseAsTaken(
      doseLogId: item.log.id,
      medicationId: item.medication.id,
      quantityToDeduct: item.schedule.doseQuantity,
    );

    // تفاعل لمسي قوي عند إتمام الجرعة
    HapticFeedback.mediumImpact();

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF10B981),
          content: Text(
            'تم تسجيل جرعة ${item.medication.tradeName} • المتبقي بالمخزون: ${item.medication.currentStock - item.schedule.doseQuantity.toInt()} حبة',
            style: const TextStyle(color: Colors.white),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<UpcomingDoseItem>>(
      stream: db.watchTodayUpcomingDoses(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return _buildEmptyDoseCard();
        }

        final nextDose = snapshot.data!.first;
        final isLowStock = nextDose.medication.currentStock <= nextDose.medication.lowStockThreshold;

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF121826),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isLowStock ? const Color(0xFFEF4444) : const Color(0xFF10B981).withOpacity(0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (isLowStock ? const Color(0xFFEF4444) : const Color(0xFF10B981)).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.medication,
                  color: isLowStock ? const Color(0xFFEF4444) : const Color(0xFF10B981),
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'الجرعة القادمة (${nextDose.schedule.timingReference})',
                          style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                        ),
                        if (isLowStock) ...[
                          const SizedBox(width: 6),
                          const Text(
                            '• تنبيه المخزون',
                            style: TextStyle(fontSize: 10, color: Color(0xFFEF4444), fontWeight: FontWeight.bold),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      '${nextDose.medication.tradeName} ${nextDose.medication.strengthValue.toInt()}${nextDose.medication.strengthUnit}',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'المخزون: ${nextDose.medication.currentStock} حبة',
                      style: TextStyle(
                        fontSize: 10,
                        color: isLowStock ? const Color(0xFFEF4444) : const Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _confirmTakeDose(context, nextDose),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                child: const Text('أخذت الجرعة', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyDoseCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF121826),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF64748B).withOpacity(0.2)),
      ),
      child: Row(
        children: const [
          Icon(Icons.check_circle_outline, color: Color(0xFF10B981), size: 20),
          SizedBox(width: 8),
          Text(
            'اكتملت جميع جرعات اليوم المجدولة',
            style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
          ),
        ],
      ),
    );
  }
}
