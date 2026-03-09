// ============================================================
// presentation/widgets/donor_card.dart
// ============================================================

import 'package:flutter/material.dart';
import '../../core/helpers.dart';
import '../../data/models/donor.dart';
import '../themes/app_colors.dart';

class DonorCard extends StatelessWidget {
  final DonorModel donor;
  final VoidCallback? onCall;
  final VoidCallback? onDelete;

  const DonorCard({
    super.key,
    required this.donor,
    this.onCall,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 0),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            // Blood group badge
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppHelpers.bloodGroupColor(donor.bloodGroup),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                donor.bloodGroup,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(donor.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 13, color: AppColors.textSecondary),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          donor.location,
                          style: Theme.of(context).textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: donor.isAvailable
                              ? AppColors.success.withOpacity(0.1)
                              : Colors.grey.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          donor.isAvailable ? '✓ Available' : 'Unavailable',
                          style: TextStyle(
                            color: donor.isAvailable
                                ? AppColors.success
                                : Colors.grey,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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
                    tooltip: 'Call Donor',
                  ),
                if (onDelete != null)
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline,
                        color: AppColors.error, size: 20),
                    tooltip: 'Remove',
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
