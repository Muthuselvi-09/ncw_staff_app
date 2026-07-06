import 'package:flutter/material.dart';
import '../components/status_chip.dart';
import '../constants/app_spacing.dart';
import '../models/customer_model.dart';
import '../theme/app_colors.dart';

class CustomerCard extends StatelessWidget {
  final Customer customer;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;
  final VoidCallback onCall;

  const CustomerCard({
    super.key,
    required this.customer,
    required this.onTap,
    required this.onMoreTap,
    required this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Dismissible(
      key: ValueKey(customer.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onMoreTap();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: const Icon(Icons.more_horiz_rounded, color: AppColors.primary),
      ),
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primary.withOpacity(0.12),
                  child: Text(
                    customer.name.isNotEmpty ? customer.name[0].toUpperCase() : '?',
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              customer.name,
                              style: textTheme.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          StatusChip.activeInactive(customer.isActive),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(customer.phone, style: textTheme.bodyMedium),
                      const SizedBox(height: 2),
                      Text('${customer.city}, ${customer.state}', style: textTheme.bodyMedium),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            _formatDate(customer.createdDate),
                            style: textTheme.labelSmall,
                          ),
                          const Spacer(),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.call_outlined, size: 19, color: AppColors.secondary),
                            onPressed: onCall,
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: Icon(Icons.more_vert_rounded, size: 19, color: Theme.of(context).iconTheme.color),
                            onPressed: onMoreTap,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) => '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
}
