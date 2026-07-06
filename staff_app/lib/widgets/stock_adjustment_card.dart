import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';
import '../models/billing_model.dart';
import '../theme/app_colors.dart';

class StockAdjustmentCard extends StatelessWidget {
  final StockAdjustment adjustment;
  final VoidCallback onView;
  final VoidCallback onPrint;
  final VoidCallback onDownload;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const StockAdjustmentCard({
    super.key,
    required this.adjustment,
    required this.onView,
    required this.onPrint,
    required this.onDownload,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onView,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.swap_horiz_rounded, color: AppColors.secondary, size: 20),
                  const SizedBox(width: 8),
                  Expanded(child: Text(adjustment.adjustmentNumber, style: textTheme.titleMedium)),
                  Text(_formatDate(adjustment.date), style: textTheme.labelSmall),
                ],
              ),
              const SizedBox(height: 6),
              Text('Qty: ${adjustment.totalQty}', style: textTheme.bodyLarge),
              const SizedBox(height: 2),
              Text('Remarks: ${adjustment.remarks}', style: textTheme.bodyMedium),
              const SizedBox(height: 2),
              Text('Created by ${adjustment.createdBy}', style: textTheme.labelSmall),
              const Divider(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(icon: const Icon(Icons.visibility_outlined, size: 20), onPressed: onView),
                  IconButton(icon: const Icon(Icons.print_outlined, size: 20), onPressed: onPrint),
                  IconButton(icon: const Icon(Icons.download_outlined, size: 20), onPressed: onDownload),
                  IconButton(icon: const Icon(Icons.edit_outlined, size: 20), onPressed: onEdit),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, size: 20, color: AppColors.error),
                    onPressed: onDelete,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) => '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
}
