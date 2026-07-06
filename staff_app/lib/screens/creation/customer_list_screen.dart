import 'package:flutter/material.dart';
import '../../components/action_bottom_sheet.dart';
import '../../components/app_search_bar.dart';
import '../../components/confirm_dialog.dart';
import '../../components/empty_state.dart';
import '../../components/skeleton_loader.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import '../../data/mock_data.dart';
import '../../models/customer_model.dart';
import '../../widgets/customer_card.dart';
import 'add_customer_screen.dart';

class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({super.key});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  bool _isLoading = true;
  String _query = '';
  late List<Customer> _customers;

  @override
  void initState() {
    super.initState();
    _customers = List.of(MockData.customers);
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  List<Customer> get _filtered {
    if (_query.isEmpty) return _customers;
    final q = _query.toLowerCase();
    return _customers.where((c) => c.name.toLowerCase().contains(q) || c.phone.contains(q)).toList();
  }

  void _showActions(Customer customer) {
    ActionBottomSheet.show(
      context,
      title: customer.name,
      actions: [
        ActionItem(icon: Icons.visibility_outlined, label: 'View', onTap: () {}),
        ActionItem(icon: Icons.edit_outlined, label: 'Edit', onTap: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddCustomerScreen()));
        }),
        ActionItem(icon: Icons.call_outlined, label: 'Call', onTap: () {}),
        ActionItem(icon: Icons.share_outlined, label: 'Share', onTap: () {}),
        ActionItem(
          icon: Icons.delete_outline,
          label: 'Delete',
          isDanger: true,
          onTap: () async {
            final confirmed = await ConfirmDialog.show(
              context,
              title: 'Delete Customer',
              message: 'Are you sure you want to delete "${customer.name}"? This cannot be undone.',
            );
            if (confirmed) {
              setState(() => _customers.removeWhere((c) => c.id == customer.id));
            }
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final customers = _filtered;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customers'),
        bottom: AppSearchBar(
          hint: 'Search customer name or phone',
          onChanged: (value) => setState(() => _query = value),
          onFilterTap: () {},
          onSortTap: () {},
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddCustomerScreen())),
        icon: const Icon(Icons.add),
        label: const Text('Add Customer'),
      ),
      body: _isLoading
          ? ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: 5,
              itemBuilder: (_, __) => const SkeletonCard(),
            )
          : customers.isEmpty
              ? EmptyState(
                  icon: Icons.people_outline_rounded,
                  title: AppStrings.noCustomers,
                  subtitle: AppStrings.noCustomersSub,
                  actionLabel: 'Add Customer',
                  onAction: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddCustomerScreen())),
                )
              : RefreshIndicator(
                  onRefresh: () async => Future.delayed(const Duration(milliseconds: 600)),
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 96),
                    itemCount: customers.length,
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: CustomerCard(
                          customer: customer,
                          onTap: () {},
                          onMoreTap: () => _showActions(customer),
                          onCall: () {},
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
