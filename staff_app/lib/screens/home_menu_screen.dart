import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'billing/add_estimation_screen.dart';
import 'billing/add_quotation_screen.dart';
import 'creation/add_party_screen.dart';
import 'creation/add_product_screen_v2.dart';
import 'stock/add_stock_adjustment_screen.dart';

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Billing System Launcher'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _MenuTile(
            title: 'Add Estimation',
            subtitle: 'EST036/26-27 | Calculation Sheet',
            icon: Icons.receipt_long_rounded,
            color: AppColors.primary,
            page: AddEstimationScreen(),
          ),
          SizedBox(height: 12),
          _MenuTile(
            title: 'Add Quotation',
            subtitle: 'QTN048/26-27 | Official Quote',
            icon: Icons.text_snippet_rounded,
            color: AppColors.primary,
            page: AddQuotationScreen(),
          ),
          SizedBox(height: 12),
          _MenuTile(
            title: 'Add Customer (Party)',
            subtitle: 'Register new customer info',
            icon: Icons.person_add_alt_1_rounded,
            color: AppColors.secondary,
            page: AddPartyScreen(),
          ),
          SizedBox(height: 12),
          _MenuTile(
            title: 'Add Product (v2)',
            subtitle: 'Register unit rates & stock behavior',
            icon: Icons.add_box_rounded,
            color: AppColors.secondary,
            page: AddProductScreenV2(),
          ),
          SizedBox(height: 12),
          _MenuTile(
            title: 'Add Stock Adjustment',
            subtitle: 'Increment/decrement stock balances',
            icon: Icons.compare_arrows_rounded,
            color: AppColors.warning,
            page: AddStockAdjustmentScreen(),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.page,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.md),
          onTap: () {
            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) => page,
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  const begin = Offset(0.0, 0.08);
                  const end = Offset.zero;
                  const curve = Curves.easeOutCubic;
                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textMuted, size: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
