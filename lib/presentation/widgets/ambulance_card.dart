// ============================================================
// presentation/widgets/ambulance_card.dart
// ============================================================

import 'package:flutter/material.dart';
import '../../data/models/ambulance.dart';
import '../themes/app_colors.dart';

class AmbulanceCard extends StatelessWidget {
  final AmbulanceModel ambulance;
  final VoidCallback? onCall;
  final VoidCallback? onDelete;

  const AmbulanceCard({
    super.key,
    required this.ambulance,
    this.onCall,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.info.withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.local_shipping_outlined,
                  color: AppColors.info, size: 28),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ambulance.driverName,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '🚑 ${ambulance.vehicleNumber}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    '📍 ${ambulance.area}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 3),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: ambulance.isAvailable
                          ? AppColors.success.withOpacity(0.1)
                          : Colors.grey.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      ambulance.isAvailable ? '✓ Available' : 'Busy',
                      style: TextStyle(
                        color: ambulance.isAvailable
                            ? AppColors.success
                            : Colors.grey,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                if (onCall != null)
                  IconButton(
                    onPressed: onCall,
                    icon: const Icon(Icons.phone, color: AppColors.success),
                  ),
                if (onDelete != null)
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline,
                        color: AppColors.error, size: 20),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
