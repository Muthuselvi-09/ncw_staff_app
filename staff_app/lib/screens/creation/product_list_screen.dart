import 'package:flutter/material.dart';
import '../../components/action_bottom_sheet.dart';
import '../../components/app_search_bar.dart';
import '../../components/confirm_dialog.dart';
import '../../components/empty_state.dart';
import '../../components/skeleton_loader.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import '../../data/mock_data.dart';
import '../../models/product_model.dart';
import '../../widgets/product_card.dart';
import 'add_product_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  bool _isLoading = true;
  String _query = '';
  late List<Product> _products;

  @override
  void initState() {
    super.initState();
    _products = List.of(MockData.products);
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  List<Product> get _filtered {
    if (_query.isEmpty) return _products;
    final q = _query.toLowerCase();
    return _products.where((p) => p.name.toLowerCase().contains(q) || p.code.toLowerCase().contains(q)).toList();
  }

  void _showActions(Product product) {
    ActionBottomSheet.show(
      context,
      title: product.name,
      actions: [
        ActionItem(icon: Icons.visibility_outlined, label: 'View', onTap: () {}),
        ActionItem(icon: Icons.edit_outlined, label: 'Edit', onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddProductScreen()));
        }),
        ActionItem(icon: Icons.inventory_outlined, label: 'Stock Details', onTap: () {}),
        ActionItem(
          icon: Icons.delete_outline,
          label: 'Delete',
          isDanger: true,
          onTap: () async {
            final confirmed = await ConfirmDialog.show(
              context,
              title: 'Delete Product',
              message: 'Are you sure you want to delete "${product.name}"?',
            );
            if (confirmed) {
              setState(() => _products.removeWhere((p) => p.id == product.id));
            }
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = _filtered;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        bottom: AppSearchBar(
          hint: 'Search by name or product code',
          onChanged: (value) => setState(() => _query = value),
          onSortTap: () {},
          onFilterTap: () {},
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddProductScreen())),
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
      body: _isLoading
          ? ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: 5,
              itemBuilder: (_, __) => const SkeletonCard(),
            )
          : products.isEmpty
              ? EmptyState(
                  icon: Icons.inventory_2_outlined,
                  title: AppStrings.noProducts,
                  subtitle: AppStrings.noProductsSub,
                  actionLabel: 'Add Product',
                  onAction: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddProductScreen())),
                )
              : RefreshIndicator(
                  onRefresh: () async => Future.delayed(const Duration(milliseconds: 600)),
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 96),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: ProductCard(
                          product: product,
                          onTap: () {},
                          onMoreTap: () => _showActions(product),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
