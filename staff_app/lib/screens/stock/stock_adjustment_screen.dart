import 'package:flutter/material.dart';
import '../../components/app_search_bar.dart';
import '../../components/confirm_dialog.dart';
import '../../components/empty_state.dart';
import '../../components/skeleton_loader.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import '../../data/mock_data.dart';
import '../../models/billing_model.dart';
import '../../widgets/stock_adjustment_card.dart';
import 'add_stock_adjustment_screen.dart';

class StockAdjustmentScreen extends StatefulWidget {
  const StockAdjustmentScreen({super.key});

  @override
  State<StockAdjustmentScreen> createState() => _StockAdjustmentScreenState();
}

class _StockAdjustmentScreenState extends State<StockAdjustmentScreen> {
  bool _isLoading = true;
  String _query = '';
  late List<StockAdjustment> _adjustments;

  @override
  void initState() {
    super.initState();
    _adjustments = List.of(MockData.stockAdjustments);
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  List<StockAdjustment> get _filtered {
    if (_query.isEmpty) return _adjustments;
    final q = _query.toLowerCase();
    return _adjustments.where((a) => a.adjustmentNumber.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final adjustments = _filtered;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Adjustment'),
        bottom: AppSearchBar(
          hint: 'Search adjustment number',
          onChanged: (v) => setState(() => _query = v),
          onSortTap: null,
          showSort: false,
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddStockAdjustmentScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('New Adjustment'),
      ),
      body: _isLoading
          ? ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: 3,
              itemBuilder: (_, __) => const SkeletonCard(),
            )
          : adjustments.isEmpty
              ? EmptyState(
                  icon: Icons.swap_horiz_rounded,
                  title: AppStrings.noAdjustments,
                  subtitle: AppStrings.noAdjustmentsSub,
                )
              : RefreshIndicator(
                  onRefresh: () async => Future.delayed(const Duration(milliseconds: 600)),
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 96),
                    itemCount: adjustments.length,
                    itemBuilder: (context, index) {
                      final adj = adjustments[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: StockAdjustmentCard(
                          adjustment: adj,
                          onView: () {},
                          onPrint: () {},
                          onDownload: () {},
                          onEdit: () {},
                          onDelete: () async {
                            final confirmed = await ConfirmDialog.show(
                              context,
                              title: 'Delete Adjustment',
                              message: 'Delete adjustment ${adj.adjustmentNumber}?',
                            );
                            if (confirmed) setState(() => _adjustments.removeWhere((a) => a.id == adj.id));
                          },
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
