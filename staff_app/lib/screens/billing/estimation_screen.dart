import 'package:flutter/material.dart';
import '../../components/app_search_bar.dart';
import '../../components/confirm_dialog.dart';
import '../../components/empty_state.dart';
import '../../components/skeleton_loader.dart';
import '../../constants/app_spacing.dart';
import '../../constants/app_strings.dart';
import '../../data/mock_data.dart';
import '../../models/billing_model.dart';
import '../../widgets/bill_document_card.dart';
import 'add_estimation_screen.dart';

class EstimationScreen extends StatefulWidget {
  final bool embedded;
  const EstimationScreen({super.key, this.embedded = false});

  @override
  State<EstimationScreen> createState() => _EstimationScreenState();
}

class _EstimationScreenState extends State<EstimationScreen> {
  bool _isLoading = true;
  String _query = '';
  BillStatus _statusFilter = BillStatus.active;
  late List<BillDocument> _documents;

  @override
  void initState() {
    super.initState();
    _documents = List.of(MockData.estimations);
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  List<BillDocument> get _filtered {
    return _documents.where((d) {
      final matchesStatus = d.status == _statusFilter;
      final matchesQuery = _query.isEmpty ||
          d.billNumber.toLowerCase().contains(_query.toLowerCase()) ||
          d.customerName.toLowerCase().contains(_query.toLowerCase());
      return matchesStatus && matchesQuery;
    }).toList();
  }

  Widget _buildBody() {
    final docs = _filtered;

    if (_isLoading) {
      return ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: 4,
        itemBuilder: (_, __) => const SkeletonCard(),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
          child: SegmentedButton<BillStatus>(
            segments: const [
              ButtonSegment(value: BillStatus.active, label: Text('Active')),
              ButtonSegment(value: BillStatus.draft, label: Text('Draft')),
              ButtonSegment(value: BillStatus.cancelled, label: Text('Cancelled')),
            ],
            selected: {_statusFilter},
            onSelectionChanged: (s) => setState(() => _statusFilter = s.first),
          ),
        ),
        Expanded(
          child: docs.isEmpty
              ? EmptyState(
                  icon: Icons.request_quote_outlined,
                  title: AppStrings.noEstimations,
                  subtitle: AppStrings.noEstimationsSub,
                )
              : RefreshIndicator(
                  onRefresh: () async => Future.delayed(const Duration(milliseconds: 600)),
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 96),
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final doc = docs[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: BillDocumentCard(
                          document: doc,
                          onView: () {},
                          onPrint: () {},
                          onDownload: () {},
                          onEdit: () {},
                          onDelete: () async {
                            final confirmed = await ConfirmDialog.show(
                              context,
                              title: 'Delete Estimation',
                              message: 'Delete estimation ${doc.billNumber}?',
                            );
                            if (confirmed) setState(() => _documents.removeWhere((d) => d.id == doc.id));
                          },
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = _buildBody();
    final fab = FloatingActionButton.extended(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AddEstimationScreen()),
        );
      },
      icon: const Icon(Icons.add),
      label: const Text('New Estimation'),
    );

    if (widget.embedded) {
      return Scaffold(
        floatingActionButton: fab,
        body: Column(
          children: [
            AppSearchBar(hint: 'Search bill no. or customer', onChanged: (v) => setState(() => _query = v)),
            Expanded(child: content),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estimations'),
        bottom: AppSearchBar(hint: 'Search bill no. or customer', onChanged: (v) => setState(() => _query = v)),
      ),
      floatingActionButton: fab,
      body: content,
    );
  }
}
