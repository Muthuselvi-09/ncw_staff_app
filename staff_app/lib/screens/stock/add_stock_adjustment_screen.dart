import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/mock_data.dart';
import '../../models/bill_line_item.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_dropdown.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/common_widgets.dart';

class AddStockAdjustmentScreen extends StatefulWidget {
  const AddStockAdjustmentScreen({super.key});

  @override
  State<AddStockAdjustmentScreen> createState() => _AddStockAdjustmentScreenState();
}

class _AddStockAdjustmentScreenState extends State<AddStockAdjustmentScreen> {
  final _formKey = GlobalKey<FormState>();

  DateTime _entryDate = DateTime.now();
  final _notesCtrl = TextEditingController();

  String? _selectedProduct;
  String? _selectedAction;
  String? _unit;
  final _qtyCtrl = TextEditingController(text: '1');

  final List<StockAdjustmentItem> _items = [];
  int _idCounter = 0;

  @override
  void dispose() {
    _notesCtrl.dispose();
    _qtyCtrl.dispose();
    super.dispose();
  }

  void _onProductSelected(String? name) {
    if (name == null) return;
    final match = MockData.productsJson.firstWhere(
      (p) => p['name'] == name,
      orElse: () => {'name': name, 'unit': 'PCS'},
    );
    setState(() {
      _selectedProduct = name;
      _unit = match['unit'] as String;
    });
  }

  void _addItem() {
    if (_selectedProduct == null || _selectedAction == null || _unit == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select product, unit and action.')),
      );
      return;
    }
    final qty = double.tryParse(_qtyCtrl.text) ?? 0;
    if (qty <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Quantity must be greater than zero.')),
      );
      return;
    }

    setState(() {
      _items.add(StockAdjustmentItem(
        id: 'sai_${_idCounter++}',
        product: _selectedProduct!,
        unit: _unit!,
        qty: qty,
        action: _selectedAction!,
      ));
      _selectedProduct = null;
      _unit = null;
      _selectedAction = null;
      _qtyCtrl.text = '1';
    });
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (_items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one stock adjustment item.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Stock adjustments submitted successfully.')),
    );
    Navigator.of(context).pop();
  }

  void _saveDraft() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Stock adjustments saved as draft.')),
    );
    Navigator.of(context).pop();
  }

  double get _totalQty => _items.fold<double>(0, (sum, item) => sum + item.qty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A148C),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Add Stock Adjustment',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.5),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_rounded, color: Colors.white, size: 22),
            onPressed: _saveDraft,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                children: [
                  // 1. Metadata Form Card
                  SoftCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        InkWell(
                          onTap: () async {
                            final selected = await showDatePicker(
                              context: context,
                              initialDate: _entryDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (selected != null) {
                              setState(() {
                                _entryDate = selected;
                              });
                            }
                          },
                          child: IgnorePointer(
                            child: AppTextField(
                              label: 'Entry Date',
                              required: true,
                              controller: TextEditingController(
                                text: DateFormat('dd-MM-yyyy').format(_entryDate),
                              ),
                              suffix: const Icon(Icons.calendar_today_outlined, size: 18, color: AppColors.textSecondary),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          label: 'Remarks',
                          required: true,
                          hint: 'Enter remarks',
                          controller: _notesCtrl,
                          maxLines: 3,
                          maxLength: 50,
                          helperText: 'Max Char : 50 (Restricted char : ?!<<>)+=-_|^%\$#@)',
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return 'Remarks is required';
                            }
                            if (val.length > 50) {
                              return 'Remarks cannot exceed 50 characters';
                            }
                            final restricted = RegExp(r'[?!<>\)+=\-_\|%\$#@\^]');
                            if (restricted.hasMatch(val)) {
                              return 'Remarks contains restricted characters';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 2. Add Entry Block Form Card
                  SoftCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Row 1: Product & Unit
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: AppDropdown<String>(
                                label: 'Product',
                                required: true,
                                value: _selectedProduct,
                                hint: 'Select Product',
                                items: MockData.productsJson.map((p) => p['name'] as String).toList(),
                                onChanged: _onProductSelected,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AppDropdown<String>(
                                label: 'Unit',
                                required: true,
                                value: _unit,
                                hint: 'Select Unit',
                                items: MockData.units,
                                onChanged: (v) => setState(() => _unit = v),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row 2: Qty & Action
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: AppTextField(
                                label: 'Qty',
                                required: true,
                                controller: _qtyCtrl,
                                hint: 'Enter quantity',
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AppDropdown<String>(
                                label: 'Action',
                                required: true,
                                value: _selectedAction,
                                hint: 'Select Action',
                                items: MockData.stockActions,
                                onChanged: (v) => setState(() => _selectedAction = v),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Add To Bill Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0EA5A4), // emerald green/teal
                            foregroundColor: Colors.white,
                            minimumSize: const Size.fromHeight(44),
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.md)),
                          ),
                          onPressed: _addItem,
                          child: const Text(
                            'Add To Bill',
                            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 3. Total Quantity Indicator Card
                  SoftCard(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Quantity :',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                        Text(
                          _totalQty.toStringAsFixed(0),
                          style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: Color(0xFF0EA5A4)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 4. Adjustments Items Header Table
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Table Header Header
                          Container(
                            color: const Color(0xFF1E293B),
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                            child: const Row(
                              children: [
                                SizedBox(width: 25, child: Text('#', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.bold))),
                                Expanded(flex: 3, child: Text('Product', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.bold))),
                                SizedBox(width: 45, child: Text('Unit', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                                SizedBox(width: 35, child: Text('QTY', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                                Expanded(flex: 2, child: Text('Stock Action', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                                SizedBox(width: 40, child: Text('Action', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                              ],
                            ),
                          ),
                          
                          if (_items.isEmpty)
                            _buildEmptyState()
                          else
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _items.length,
                              separatorBuilder: (_, __) => const Divider(height: 1, color: AppColors.border),
                              itemBuilder: (context, index) {
                                final item = _items[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 25,
                                        child: Text(
                                          '${index + 1}',
                                          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          item.product,
                                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 45,
                                        child: Text(
                                          item.unit,
                                          style: const TextStyle(fontSize: 11, color: AppColors.textPrimary),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 35,
                                        child: Text(
                                          item.qty.toStringAsFixed(0),
                                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Text(
                                          item.action,
                                          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 40,
                                        child: IconButton(
                                          visualDensity: VisualDensity.compact,
                                          padding: EdgeInsets.zero,
                                          icon: const Icon(Icons.remove_circle_outline_rounded, color: AppColors.danger, size: 16),
                                          onPressed: () {
                                            setState(() {
                                              _items.removeAt(index);
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),

            // 5. Sticky Bottom Action Footer
            StickyBottomBar(
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E293B),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sm)),
                      ),
                      onPressed: _submitForm,
                      child: const Text(
                        'SUBMIT',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4A148C),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sm)),
                      ),
                      onPressed: _saveDraft,
                      child: const Text(
                        'DRAFT',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                      ),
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

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 36.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 72,
              width: 72,
              decoration: BoxDecoration(
                color: Colors.purple.shade50.withValues(alpha: 0.8),
                shape: BoxShape.circle,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Icon(Icons.description_rounded, size: 20, color: Colors.purple.shade200),
                  ),
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF7B1FA2),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.shade200.withValues(alpha: 0.5),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.inventory_2_rounded, color: Colors.white, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'No items added yet',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 3),
            const Text(
              'Add items to adjust stock',
              style: TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
