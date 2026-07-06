import 'package:flutter/material.dart';
import 'quotation_screen.dart';
import 'estimation_screen.dart';

class BillingHubScreen extends StatefulWidget {
  const BillingHubScreen({super.key});

  @override
  State<BillingHubScreen> createState() => _BillingHubScreenState();
}

class _BillingHubScreenState extends State<BillingHubScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Billing'),
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Quotation'),
              Tab(text: 'Estimation'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            QuotationScreen(embedded: true),
            EstimationScreen(embedded: true),
          ],
        ),
      ),
    );
  }
}
