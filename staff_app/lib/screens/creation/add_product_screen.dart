import 'package:flutter/material.dart';
import '../../components/app_button.dart';
import '../../components/app_text_field.dart';
import '../../constants/app_spacing.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _code = TextEditingController();
  final _category = TextEditingController();
  final _unit = TextEditingController();
  final _price = TextEditingController();
  final _description = TextEditingController();
  bool _stockMaintain = true;
  bool _negativeStock = false;
  bool _isSaving = false;

  void _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product saved locally (mock).')),
    );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    for (final c in [_name, _code, _category, _unit, _price, _description]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Product')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 24),
          children: [
            AppTextField(label: 'Product Name', controller: _name, required: true),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(child: AppTextField(label: 'Product Code', controller: _code, required: true)),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: AppTextField(label: 'Category', controller: _category, required: true)),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(child: AppTextField(label: 'Unit', controller: _unit, required: true, hint: 'e.g. Box, Pcs')),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AppTextField(
                    label: 'Price',
                    controller: _price,
                    required: true,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Stock Maintain'),
                    subtitle: const Text('Track stock quantity for this product'),
                    value: _stockMaintain,
                    onChanged: (v) => setState(() => _stockMaintain = v),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Negative Stock'),
                    subtitle: const Text('Allow selling below zero stock'),
                    value: _negativeStock,
                    onChanged: (v) => setState(() => _negativeStock = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(label: 'Description', controller: _description, maxLines: 3),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Cancel',
                    variant: AppButtonVariant.outline,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppButton(label: 'Save', isLoading: _isSaving, onPressed: _handleSave),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
