import 'package:flutter/material.dart';
import '../components/status_chip.dart';
import '../constants/app_spacing.dart';
import '../models/billing_model.dart';
import '../theme/app_colors.dart';

class BillDocumentCard extends StatelessWidget {
  final BillDocument document;
  final VoidCallback onView;
  final VoidCallback onPrint;
  final VoidCallback onDownload;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const BillDocumentCard({
    super.key,
    required this.document,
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
                  Expanded(
                    child: Text(document.billNumber, style: textTheme.titleMedium),
                  ),
                  StatusChip.fromBillStatus(document.status),
                ],
              ),
              const SizedBox(height: 6),
              Text(document.customerName, style: textTheme.bodyLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text('Agent: ${document.agentName} · ${_formatDate(document.billDate)}', style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Text(
                    '₹${document.billValue.toStringAsFixed(0)}',
                    style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text('· ${document.billQty}', style: textTheme.bodyMedium),
                  const Spacer(),
                  Text('By ${document.creator}', style: textTheme.labelSmall),
                ],
              ),
              const Divider(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ActionIcon(icon: Icons.visibility_outlined, onTap: onView),
                  _ActionIcon(icon: Icons.print_outlined, onTap: onPrint),
                  _ActionIcon(icon: Icons.download_outlined, onTap: onDownload),
                  _ActionIcon(icon: Icons.edit_outlined, onTap: onEdit),
                  _ActionIcon(icon: Icons.delete_outline, onTap: onDelete, isDanger: true),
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

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isDanger;
  const _ActionIcon({required this.icon, required this.onTap, this.isDanger = false});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      visualDensity: VisualDensity.compact,
      icon: Icon(icon, size: 20, color: isDanger ? AppColors.error : AppColors.textSecondaryLight),
      onPressed: onTap,
    );
  }
}
