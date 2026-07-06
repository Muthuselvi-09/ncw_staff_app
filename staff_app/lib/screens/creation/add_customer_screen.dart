import 'package:flutter/material.dart';
import '../../components/app_button.dart';
import '../../components/app_text_field.dart';
import '../../constants/app_spacing.dart';

class AddCustomerScreen extends StatefulWidget {
  const AddCustomerScreen({super.key});

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  final _altMobile = TextEditingController();
  final _address = TextEditingController();
  final _city = TextEditingController();
  final _district = TextEditingController();
  final _state = TextEditingController();
  final _pincode = TextEditingController();
  final _gst = TextEditingController();
  final _email = TextEditingController();
  final _remarks = TextEditingController();
  bool _isSaving = false;

  void _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Customer saved locally (mock).')),
    );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    for (final c in [_name, _mobile, _altMobile, _address, _city, _district, _state, _pincode, _gst, _email, _remarks]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Customer')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 24),
          children: [
            AppTextField(label: 'Customer Name', controller: _name, required: true),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              label: 'Mobile Number',
              controller: _mobile,
              required: true,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(label: 'Alternate Number', controller: _altMobile, keyboardType: TextInputType.phone),
            const SizedBox(height: AppSpacing.md),
            AppTextField(label: 'Address', controller: _address, required: true, maxLines: 2),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(child: AppTextField(label: 'City', controller: _city, required: true)),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: AppTextField(label: 'District', controller: _district, required: true)),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(child: AppTextField(label: 'State', controller: _state, required: true)),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AppTextField(
                    label: 'Pincode',
                    controller: _pincode,
                    required: true,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(label: 'GST Number', controller: _gst),
            const SizedBox(height: AppSpacing.md),
            AppTextField(label: 'Email', controller: _email, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: AppSpacing.md),
            AppTextField(label: 'Remarks', controller: _remarks, maxLines: 3),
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
