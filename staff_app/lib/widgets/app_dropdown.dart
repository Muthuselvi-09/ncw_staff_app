import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.required = false,
    this.icon,
    this.itemLabel,
    this.hint = 'Select',
    this.onAddPressed,
    this.validator,
  });

  final String label;
  final List<T> items;
  final T? value;
  final void Function(T?) onChanged;
  final bool required;
  final IconData? icon;
  final String Function(T item)? itemLabel;
  final String hint;
  final VoidCallback? onAddPressed;
  final String? Function(T?)? validator;

  @override
  Widget build(BuildContext context) {
    final field = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
            children: [
              if (required)
                const TextSpan(text: '  *', style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<T>(
          initialValue: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textSecondary),
          validator: validator,
          style: const TextStyle(fontSize: 14.5, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon, size: 20, color: AppColors.textSecondary) : null,
          ),
          hint: Text(hint, style: const TextStyle(color: AppColors.textMuted, fontSize: 14)),
          items: items
              .map((e) => DropdownMenuItem<T>(
                    value: e,
                    child: Text(
                      itemLabel != null ? itemLabel!(e) : e.toString(),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );

    if (onAddPressed == null) return field;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: field),
        const SizedBox(width: 8),
        _AddIconButton(onPressed: onAddPressed!),
      ],
    );
  }
}

class _AddIconButton extends StatelessWidget {
  const _AddIconButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.textPrimary,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: onPressed,
        child: const SizedBox(
          height: 48,
          width: 48,
          child: Icon(Icons.add_rounded, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}
