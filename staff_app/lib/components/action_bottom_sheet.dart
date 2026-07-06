import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';

class ActionItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDanger;

  const ActionItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDanger = false,
  });
}

class ActionBottomSheet {
  static Future<void> show(BuildContext context, {String? title, required List<ActionItem> actions}) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 4,
                  width: 40,
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                if (title != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Text(title, style: Theme.of(context).textTheme.titleMedium),
                  ),
                ...actions.map(
                  (action) => ListTile(
                    leading: Icon(
                      action.icon,
                      color: action.isDanger ? Theme.of(context).colorScheme.error : null,
                    ),
                    title: Text(
                      action.label,
                      style: TextStyle(
                        color: action.isDanger ? Theme.of(context).colorScheme.error : null,
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      action.onTap();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
