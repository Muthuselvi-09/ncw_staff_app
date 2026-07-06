import 'package:flutter/material.dart';
import '../../components/app_button.dart';
import '../../components/app_text_field.dart';
import '../../constants/app_spacing.dart';
import '../../theme/app_colors.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _contactController = TextEditingController();
  bool _isLoading = false;
  bool _sent = false;

  void _handleSend() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _sent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: _sent ? _buildSuccess(context) : _buildForm(context),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Reset your password', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(
            'Enter your registered mobile number or email. We\'ll send a reset link once backend is connected.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xl),
          AppTextField(
            label: 'Mobile Number / Email',
            hint: 'Enter your registered contact',
            controller: _contactController,
            required: true,
            prefixIcon: const Icon(Icons.alternate_email_rounded),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton(label: 'Send Reset Link', onPressed: _handleSend, isLoading: _isLoading),
        ],
      ),
    );
  }

  Widget _buildSuccess(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: AppSpacing.xxl),
        Container(
          height: 88,
          width: 88,
          decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), shape: BoxShape.circle),
          child: const Icon(Icons.mark_email_read_outlined, color: AppColors.success, size: 44),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('Check your inbox', style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
        const SizedBox(height: 6),
        Text(
          'If an account exists for this contact, a reset link has been sent.',
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(label: 'Back to Sign In', onPressed: () => Navigator.of(context).pop(), variant: AppButtonVariant.outline),
      ],
    );
  }

  @override
  void dispose() {
    _contactController.dispose();
    super.dispose();
  }
}
