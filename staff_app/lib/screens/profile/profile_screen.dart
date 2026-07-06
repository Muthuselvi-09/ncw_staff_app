import 'package:flutter/material.dart';
import '../../components/confirm_dialog.dart';
import '../../constants/app_spacing.dart';
import '../../theme/app_colors.dart';
import '../auth/sign_in_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 42,
                  backgroundColor: AppColors.primary,
                  child: Text('NF', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text('NCW Fireworks Retail', style: Theme.of(context).textTheme.titleLarge),
                Text('Staff · Sales Executive', style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _ProfileTile(icon: Icons.person_outline_rounded, label: 'Edit Profile'),
          _ProfileTile(icon: Icons.lock_outline_rounded, label: 'Change Password'),
          _ProfileTile(icon: Icons.notifications_outlined, label: 'Notification Preferences'),
          _ProfileTile(icon: Icons.dark_mode_outlined, label: 'App Theme'),
          _ProfileTile(icon: Icons.help_outline_rounded, label: 'Help & Support'),
          _ProfileTile(icon: Icons.info_outline_rounded, label: 'About App'),
          const SizedBox(height: AppSpacing.md),
          _ProfileTile(
            icon: Icons.logout_rounded,
            label: 'Logout',
            isDanger: true,
            onTap: () async {
              final confirmed = await ConfirmDialog.show(
                context,
                title: 'Logout',
                message: 'Are you sure you want to logout?',
                confirmLabel: 'Logout',
              );
              if (confirmed && context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const SignInScreen()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDanger;
  final VoidCallback? onTap;

  const _ProfileTile({required this.icon, required this.label, this.isDanger = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = isDanger ? AppColors.error : Theme.of(context).iconTheme.color;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(label, style: TextStyle(color: color)),
        trailing: isDanger ? null : const Icon(Icons.chevron_right_rounded),
        onTap: onTap ?? () {},
      ),
    );
  }
}
