import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/mock_data.dart';
import '../../models/bill_line_item.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_dropdown.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/common_widgets.dart';

class AddEstimationScreen extends StatefulWidget {
  const AddEstimationScreen({super.key});

  @override
  State<AddEstimationScreen> createState() => _AddEstimationScreenState();
}

class _AddEstimationScreenState extends State<AddEstimationScreen> {
  static const String estimateNumber = 'EST036/26-27';

  final _formKey = GlobalKey<FormState>();

  // Main Form fields
  DateTime _billDate = DateTime.now();
  String? _priceList;
  String? _agent;
  String? _party;

  // Add Product Sub-form
  String? _selectedProduct;
  String? _unit;
  final _qtyCtrl = TextEditingController(text: '1');
  final _ratePerQtyCtrl = TextEditingController(text: '1');
  String? _selectedRatePerUnit;
  final _priceCtrl = TextEditingController(text: '0.00');

  // List of items added
  final List<LineItem> _items = [];
  int _idCounter = 0;

  // Special Charges block fields
  final List<ChargeLine> _charges = [];
  int _chargeIdCounter = 0;
  String? _selectedChargeType;
  final _chargeValueCtrl = TextEditingController();

  // Adjustments Panel fields
  final _sec1AddCtrl = TextEditingController();
  final _sec1DiscCtrl = TextEditingController();
  final _sec2AddCtrl = TextEditingController();
  final _sec2DiscCtrl = TextEditingController();

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _ratePerQtyCtrl.dispose();
    _priceCtrl.dispose();
    _chargeValueCtrl.dispose();
    _sec1AddCtrl.dispose();
    _sec1DiscCtrl.dispose();
    _sec2AddCtrl.dispose();
    _sec2DiscCtrl.dispose();
    super.dispose();
  }

  void _onProductSelected(String? name) {
    if (name == null) return;
    final match = MockData.productsJson.firstWhere(
      (p) => p['name'] == name,
      orElse: () => MockData.productsJson.first,
    );
    setState(() {
      _selectedProduct = name;
      _unit = match['unit'] as String;
      _ratePerQtyCtrl.text = (match['rate'] as num).toDouble().toStringAsFixed(2);
      _updatePrice();
    });
  }

  void _updatePrice() {
    final qty = double.tryParse(_qtyCtrl.text) ?? 0;
    final rate = double.tryParse(_ratePerQtyCtrl.text) ?? 0;
    setState(() {
      _priceCtrl.text = (qty * rate).toStringAsFixed(2);
    });
  }

  void _addLineItem() {
    if (_selectedProduct == null || _unit == null) return;
    final qty = double.tryParse(_qtyCtrl.text) ?? 1;
    final ratePerQty = double.tryParse(_ratePerQtyCtrl.text) ?? 0;

    setState(() {
      _items.add(LineItem(
        id: 'li_${_idCounter++}',
        productName: _selectedProduct!,
        qty: qty,
        unit: _unit!,
        ratePerQty: ratePerQty,
        ratePerUnit: ratePerQty,
      ));
      // Reset input subform
      _selectedProduct = null;
      _unit = null;
      _qtyCtrl.text = '1';
      _ratePerQtyCtrl.text = '1';
      _priceCtrl.text = '0.00';
      _selectedRatePerUnit = null;
    });
  }

  void _addChargeInline() {
    final amt = double.tryParse(_chargeValueCtrl.text) ?? 0;
    if (_selectedChargeType != null && amt > 0) {
      setState(() {
        _charges.add(ChargeLine(
          id: 'ch_${_chargeIdCounter++}',
          type: _selectedChargeType!,
          value: amt,
        ));
        _selectedChargeType = null;
        _chargeValueCtrl.clear();
      });
    }
  }

  // Section Total computations
  double get _section1Total {
    double total = 0;
    for (final item in _items) {
      final match = MockData.productsJson.firstWhere(
        (p) => p['name'] == item.productName,
        orElse: () => <String, Object>{},
      );
      final cat = match['category'] as String?;
      if (cat == 'Sparklers' || cat == 'Ground Chakkar' || cat == 'Flower Pots') {
        total += item.amount;
      }
    }
    return total;
  }

  double get _section2Total {
    double total = 0;
    for (final item in _items) {
      final match = MockData.productsJson.firstWhere(
        (p) => p['name'] == item.productName,
        orElse: () => <String, Object>{},
      );
      final cat = match['category'] as String?;
      if (cat != 'Sparklers' && cat != 'Ground Chakkar' && cat != 'Flower Pots') {
        total += item.amount;
      }
    }
    return total;
  }

  double get _sec1Sum => _items.fold(0.0, (sum, item) {
        final match = MockData.productsJson.firstWhere((p) => p['name'] == item.productName, orElse: () => <String, Object>{});
        final cat = match['category'] as String?;
        if (cat == 'Sparklers' || cat == 'Ground Chakkar' || cat == 'Flower Pots') {
          return sum + item.qty;
        }
        return sum;
      });

  double get _sec2Sum => _items.fold(0.0, (sum, item) {
        final match = MockData.productsJson.firstWhere((p) => p['name'] == item.productName, orElse: () => <String, Object>{});
        final cat = match['category'] as String?;
        if (cat != 'Sparklers' && cat != 'Ground Chakkar' && cat != 'Flower Pots') {
          return sum + item.qty;
        }
        return sum;
      });

  double get _subtotal => _items.fold(0, (sum, item) => sum + item.amount);
  double get _totalQty => _items.fold(0.0, (sum, item) => sum + item.qty);
  double get _totalCharges => _charges.fold(0.0, (sum, charge) => sum + charge.value);

  // Adjustments Panel Math
  double get _sec1Add => double.tryParse(_sec1AddCtrl.text) ?? 0;
  double get _sec1Disc => double.tryParse(_sec1DiscCtrl.text) ?? 0;
  double get _sec2Add => double.tryParse(_sec2AddCtrl.text) ?? 0;
  double get _sec2Disc => double.tryParse(_sec2DiscCtrl.text) ?? 0;

  double get _totalBeforeRound {
    return _subtotal + _totalCharges + _sec1Add - _sec1Disc + _sec2Add - _sec2Disc;
  }

  double get _overallTotal => _totalBeforeRound.roundToDouble();
  double get _roundOff => _overallTotal - _totalBeforeRound;

  // Actions
  void _clearForm() {
    setState(() {
      _priceList = null;
      _agent = null;
      _party = null;
      _selectedProduct = null;
      _unit = null;
      _qtyCtrl.text = '1';
      _ratePerQtyCtrl.text = '1';
      _priceCtrl.text = '0.00';
      _selectedRatePerUnit = null;
      _items.clear();
      _charges.clear();
      _selectedChargeType = null;
      _chargeValueCtrl.clear();
      _sec1AddCtrl.clear();
      _sec1DiscCtrl.clear();
      _sec2AddCtrl.clear();
      _sec2DiscCtrl.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Form cleared.')),
    );
  }

  void _previewForm() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Showing PDF Preview of Estimation...')),
    );
  }

  void _confirmForm() {
    if (!_formKey.currentState!.validate() || _items.isEmpty) {
      if (_items.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add at least one product item.')),
        );
      }
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Estimation confirmed and saved successfully.')),
    );
    Navigator.of(context).pop();
  }

  void _saveDraft() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Estimation saved as draft.')),
    );
    Navigator.of(context).pop();
  }

  void _quickAddAgent() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quick Add Agent clicked.')),
    );
  }

  void _quickAddParty() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quick Add Party clicked.')),
    );
  }

  void _quickAddProduct() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quick Add Product clicked.')),
    );
  }

  // Table styling helpers
  Widget _buildHeaderCell(String label) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: Colors.white),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildDataCell(String text) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(fontSize: 11, color: AppColors.textPrimary),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildTotalLabelCell(String label) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Container(
        padding: const EdgeInsets.all(6),
        alignment: Alignment.centerRight,
        child: Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
        ),
      ),
    );
  }

  Widget _buildTotalValueCell(String val) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Container(
        padding: const EdgeInsets.all(6),
        alignment: Alignment.center,
        child: Text(
          '₹$val',
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFF5B21B6),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Add Estimate',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.5),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline_rounded, color: Colors.white),
            tooltip: 'Save Draft',
            onPressed: _saveDraft,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                  // 1. Top Card
                  SoftCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Estimate No.',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Text(
                                  estimateNumber,
                                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.pink),
                                ),
                                const SizedBox(width: 4),
                                Icon(Icons.info_outline_rounded, size: 16, color: Colors.grey[400]),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              'Grand Total',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '₹ ${_overallTotal.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.blue),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 2. Form Row 1 (Bill Date & PriceList)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final selected = await showDatePicker(
                              context: context,
                              initialDate: _billDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (selected != null) {
                              setState(() {
                                _billDate = selected;
                              });
                            }
                          },
                          child: IgnorePointer(
                            child: AppTextField(
                              label: 'Bill Date',
                              required: true,
                              controller: TextEditingController(
                                text: DateFormat('dd-MM-yyyy').format(_billDate),
                              ),
                              suffix: const Icon(Icons.calendar_today_outlined, size: 20, color: AppColors.textSecondary),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'PriceList',
                          required: true,
                          value: _priceList,
                          items: MockData.priceLists,
                          onChanged: (v) => setState(() => _priceList = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 3. Form Row 2 (Agent & Party with Plus)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Agent',
                          value: _agent,
                          items: MockData.agents,
                          onChanged: (v) => setState(() => _agent = v),
                          onAddPressed: _quickAddAgent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Party',
                          required: true,
                          value: _party,
                          items: MockData.parties,
                          onChanged: (v) => setState(() => _party = v),
                          onAddPressed: _quickAddParty,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 4. Stats Grid
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(AppRadii.md),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(AppRadii.sm),
                                ),
                                child: const Icon(Icons.assignment_outlined, color: AppColors.primary, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Qty', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                  const SizedBox(height: 2),
                                  Text(
                                    _totalQty.toStringAsFixed(0),
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(AppRadii.md),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(AppRadii.sm),
                                ),
                                child: const Icon(Icons.group_outlined, color: AppColors.primary, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Line Items', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                  const SizedBox(height: 2),
                                  Text(
                                    _items.length.toString(),
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 5. Select Product Card Container
                  SoftCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppDropdown<String>(
                          label: 'Select Product',
                          value: _selectedProduct,
                          items: MockData.productsJson.map((p) => p['name'] as String).toList(),
                          onChanged: _onProductSelected,
                          onAddPressed: _quickAddProduct,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 2,
                              child: AppTextField(
                                label: 'Qty',
                                controller: _qtyCtrl,
                                keyboardType: TextInputType.number,
                                onChanged: (_) => _updatePrice(),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Unit',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    height: 48,
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: AppColors.background,
                                      borderRadius: BorderRadius.circular(AppRadii.md),
                                      border: Border.all(color: AppColors.border),
                                    ),
                                    child: Text(
                                      _unit ?? 'Select Unit',
                                      style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              flex: 2,
                              child: AppTextField(
                                label: 'Rate / QTY',
                                controller: _ratePerQtyCtrl,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                onChanged: (_) => _updatePrice(),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              flex: 3,
                              child: AppDropdown<String>(
                                label: 'Rate / Unit',
                                value: _selectedRatePerUnit,
                                items: const ['Select', 'Retail', 'Purchase'],
                                onChanged: (v) => setState(() => _selectedRatePerUnit = v),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              flex: 3,
                              child: AppTextField(
                                label: 'Price',
                                controller: _priceCtrl,
                                enabled: false,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal[600],
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sm)),
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              ),
                              onPressed: _selectedProduct == null ? null : _addLineItem,
                              child: const Text('Add', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 6. Line Items Table
                  if (_items.isNotEmpty) ...[
                    SoftCard(
                      padding: EdgeInsets.zero,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        child: Table(
                          columnWidths: const {
                            0: FlexColumnWidth(0.8),
                            1: FlexColumnWidth(2.6),
                            2: FlexColumnWidth(1.2),
                            3: FlexColumnWidth(2.2),
                            4: FlexColumnWidth(2.2),
                          },
                          border: TableBorder.all(color: AppColors.border, width: 0.5),
                          children: [
                            TableRow(
                              decoration: const BoxDecoration(color: AppColors.textPrimary),
                              children: [
                                _buildHeaderCell('#'),
                                _buildHeaderCell('Product'),
                                _buildHeaderCell('QTY'),
                                _buildHeaderCell('Rate for Qty'),
                                _buildHeaderCell('Amount (\u{20B9})'),
                              ],
                            ),
                            ...List.generate(_items.length, (idx) {
                              final item = _items[idx];
                              return TableRow(
                                children: [
                                  _buildDataCell((idx + 1).toString()),
                                  _buildDataCell(item.productName),
                                  _buildDataCell(item.qty.toStringAsFixed(0)),
                                  _buildDataCell(item.ratePerQty.toStringAsFixed(2)),
                                  _buildDataCell(item.amount.toStringAsFixed(2)),
                                ],
                              );
                            }),
                            TableRow(
                              children: [
                                const TableCell(child: SizedBox.shrink()),
                                const TableCell(child: SizedBox.shrink()),
                                const TableCell(child: SizedBox.shrink()),
                                _buildTotalLabelCell('Section 1 Total'),
                                _buildTotalValueCell(_section1Total.toStringAsFixed(2)),
                              ],
                            ),
                            TableRow(
                              children: [
                                const TableCell(child: SizedBox.shrink()),
                                const TableCell(child: SizedBox.shrink()),
                                const TableCell(child: SizedBox.shrink()),
                                _buildTotalLabelCell('Section 2 Total'),
                                _buildTotalValueCell(_section2Total.toStringAsFixed(2)),
                              ],
                            ),
                            TableRow(
                              children: [
                                TableCell(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                                    child: Text('Section 1 Total : ${_sec1Sum.toStringAsFixed(0)}', style: const TextStyle(fontSize: 8.5, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                                TableCell(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                                    child: Text('Section 2 Total : ${_sec2Sum.toStringAsFixed(0)}', style: const TextStyle(fontSize: 8.5, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                                const TableCell(child: SizedBox.shrink()),
                                _buildTotalLabelCell('Subtotal'),
                                _buildTotalValueCell(_subtotal.toStringAsFixed(2)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // 7. Charges card/block (Inline Form)
                  SoftCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text(
                              'Charges',
                              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 3,
                              child: SizedBox(
                                height: 40,
                                child: DropdownButtonFormField<String>(
                                  initialValue: _selectedChargeType,
                                  isExpanded: true,
                                  icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textSecondary, size: 18),
                                  style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    hintText: 'Select',
                                    hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 12),
                                  ),
                                  items: MockData.chargeTypes.map((type) => DropdownMenuItem(
                                    value: type,
                                    child: Text(type),
                                  )).toList(),
                                  onChanged: (v) => setState(() => _selectedChargeType = v),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: SizedBox(
                                height: 40,
                                child: TextField(
                                  controller: _chargeValueCtrl,
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    hintText: 'Value',
                                    hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Material(
                              color: Colors.deepOrange[600],
                              borderRadius: BorderRadius.circular(AppRadii.sm),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(AppRadii.sm),
                                onTap: _addChargeInline,
                                child: const SizedBox(
                                  height: 40,
                                  width: 40,
                                  child: Icon(Icons.add_rounded, color: Colors.white, size: 20),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (_charges.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          const Divider(color: AppColors.border, height: 16),
                          ...List.generate(_charges.length, (idx) {
                            final charge = _charges[idx];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                children: [
                                  IconButton(
                                    visualDensity: VisualDensity.compact,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    icon: const Icon(Icons.remove_circle_outline_rounded, color: AppColors.danger, size: 16),
                                    onPressed: () => setState(() => _charges.removeAt(idx)),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(charge.type, style: const TextStyle(fontSize: 11.5, color: AppColors.textPrimary)),
                                  const Spacer(),
                                  Text('+ ₹${charge.value.toStringAsFixed(2)}', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            );
                          }),
                        ],
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Total   ₹${_totalCharges.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 8. Adjustments panel
                  SoftCard(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section 1 Inputs
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Section 1', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
                              const SizedBox(height: 8),
                              _buildAdjustmentField('Add :', _sec1AddCtrl),
                              const SizedBox(height: 8),
                              _buildAdjustmentField('Discount :', _sec1DiscCtrl),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(width: 1, height: 90, color: AppColors.border),
                        const SizedBox(width: 8),

                        // Section 2 Inputs
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Section 2', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
                              const SizedBox(height: 8),
                              _buildAdjustmentField('Add :', _sec2AddCtrl),
                              const SizedBox(height: 8),
                              _buildAdjustmentField('Discount :', _sec2DiscCtrl),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(width: 1, height: 90, color: AppColors.border),
                        const SizedBox(width: 8),

                        // Summary Totals
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _buildSummaryRow('Total', _totalBeforeRound),
                              const SizedBox(height: 6),
                              _buildSummaryRow('Round Off', _roundOff),
                              const Divider(height: 12, color: AppColors.border),
                              _buildSummaryRow('Overall Total', _overallTotal, isBold: true),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

            // 9. Bottom Action Bar
            StickyBottomBar(
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange[600],
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sm)),
                      ),
                      onPressed: _clearForm,
                      child: const Text('CLEAR', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[600],
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sm)),
                      ),
                      onPressed: _previewForm,
                      child: const Text('PREVIEW', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal[600],
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sm)),
                      ),
                      onPressed: _confirmForm,
                      child: const Text('CONFIRM', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sm)),
                      ),
                      onPressed: _saveDraft,
                      child: const Text('DRAFT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdjustmentField(String label, TextEditingController ctrl) {
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: SizedBox(
            height: 32,
            child: TextField(
              controller: ctrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(fontSize: 11, color: AppColors.textPrimary),
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                hintText: 'Value',
                hintStyle: TextStyle(fontSize: 10, color: AppColors.textMuted),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, double val, {bool isBold = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 11 : 9.5,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '₹${val.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isBold ? 13.5 : 11.5,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w700,
            color: isBold ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
