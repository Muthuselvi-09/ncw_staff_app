import 'package:flutter/material.dart';
import '../../constants/app_spacing.dart';
import '../../data/mock_data.dart';
import '../../theme/app_colors.dart';
import '../../widgets/dashboard_widgets.dart';
import '../creation/add_party_screen.dart';
import '../creation/add_product_screen_v2.dart';
import '../creation/customer_list_screen.dart';
import '../creation/product_list_screen.dart';
import '../billing/quotation_screen.dart';
import '../billing/estimation_screen.dart';
import '../stock/stock_adjustment_screen.dart';
import '../home_menu_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          const SizedBox(width: 4),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => Future.delayed(const Duration(milliseconds: 700)),
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Text('Welcome back 👋', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 2),
            Text('Here\'s what\'s happening today', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.md),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
              childAspectRatio: 1.5,
              children: [
                KpiCard(
                  label: 'Total Customers',
                  value: '${MockData.totalCustomers}',
                  icon: Icons.people_alt_outlined,
                  color: AppColors.primary,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CustomerListScreen())),
                ),
                KpiCard(
                  label: 'Total Products',
                  value: '${MockData.totalProducts}',
                  icon: Icons.inventory_2_outlined,
                  color: AppColors.secondary,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProductListScreen())),
                ),
                KpiCard(
                  label: 'Today\'s Quotations',
                  value: '${MockData.todaysQuotations}',
                  icon: Icons.description_outlined,
                  color: AppColors.info,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const QuotationScreen())),
                ),
                KpiCard(
                  label: 'Today\'s Estimations',
                  value: '${MockData.todaysEstimations}',
                  icon: Icons.request_quote_outlined,
                  color: AppColors.accent,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EstimationScreen())),
                ),
                KpiCard(
                  label: 'Total Stock Items',
                  value: '${MockData.totalStockItems}',
                  icon: Icons.warehouse_outlined,
                  color: AppColors.success,
                ),
                KpiCard(
                  label: 'Pending Bills',
                  value: '${MockData.pendingBills}',
                  icon: Icons.pending_actions_outlined,
                  color: AppColors.warning,
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),
            Text('Quick Actions', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  QuickActionButton(
                    icon: Icons.rocket_launch_rounded,
                    label: 'Billing\nLauncher',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HomeMenuScreen())),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  QuickActionButton(
                    icon: Icons.person_add_alt_1_outlined,
                    label: 'Create\nCustomer',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddPartyScreen())),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  QuickActionButton(
                    icon: Icons.add_box_outlined,
                    label: 'Create\nProduct',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddProductScreenV2())),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  QuickActionButton(
                    icon: Icons.description_outlined,
                    label: 'Create\nQuotation',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const QuotationScreen())),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  QuickActionButton(
                    icon: Icons.request_quote_outlined,
                    label: 'Create\nEstimation',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EstimationScreen())),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  QuickActionButton(
                    icon: Icons.swap_horiz_rounded,
                    label: 'Stock\nAdjustment',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StockAdjustmentScreen())),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),
            Text('Recent Activity', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Column(
                  children: const [
                    RecentActivityTile(
                      icon: Icons.description_outlined,
                      title: 'Estimation EST035/26-27 created',
                      subtitle: 'Sri Karunai Crackers',
                      time: 'Today',
                    ),
                    Divider(height: 1),
                    RecentActivityTile(
                      icon: Icons.person_add_alt_1_outlined,
                      title: 'New customer added',
                      subtitle: 'Akshaya Stickers and Crackers',
                      time: 'Yesterday',
                    ),
                    Divider(height: 1),
                    RecentActivityTile(
                      icon: Icons.swap_horiz_rounded,
                      title: 'Stock adjusted',
                      subtitle: 'STA010/26-27 · Old Stock',
                      time: '3 days ago',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}
