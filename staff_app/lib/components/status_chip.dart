import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/billing_model.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const StatusChip({super.key, required this.label, required this.color});

  factory StatusChip.fromBillStatus(BillStatus status) {
    switch (status) {
      case BillStatus.active:
        return StatusChip(label: 'Active', color: AppColors.statusActive);
      case BillStatus.draft:
        return StatusChip(label: 'Draft', color: AppColors.statusDraft);
      case BillStatus.cancelled:
        return StatusChip(label: 'Cancelled', color: AppColors.statusCancelled);
    }
  }

  factory StatusChip.yesNo(bool value, {String? yesLabel, String? noLabel}) {
    return StatusChip(
      label: value ? (yesLabel ?? 'YES') : (noLabel ?? 'NO'),
      color: value ? AppColors.yesChip : AppColors.noChip,
    );
  }

  factory StatusChip.activeInactive(bool isActive) {
    return StatusChip(
      label: isActive ? 'Active' : 'Inactive',
      color: isActive ? AppColors.statusActive : AppColors.statusDraft,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 11.5, fontWeight: FontWeight.w600),
      ),
    );
  }
}
