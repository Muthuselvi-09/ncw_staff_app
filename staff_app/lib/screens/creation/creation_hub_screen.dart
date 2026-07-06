import 'package:flutter/material.dart';
import '../../constants/app_spacing.dart';
import '../../theme/app_colors.dart';
import 'customer_list_screen.dart';
import 'product_list_screen.dart';

class CreationHubScreen extends StatelessWidget {
  const CreationHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Creation')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            _HubTile(
              icon: Icons.people_alt_outlined,
              title: 'Customer (Party)',
              subtitle: 'Manage customer records',
              color: AppColors.primary,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CustomerListScreen())),
            ),
            const SizedBox(height: AppSpacing.md),
            _HubTile(
              icon: Icons.inventory_2_outlined,
              title: 'Product',
              subtitle: 'Manage product catalog & stock',
              color: AppColors.secondary,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProductListScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

class _HubTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _HubTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(AppRadius.md)),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
