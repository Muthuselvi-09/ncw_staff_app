import 'package:flutter/material.dart';
import '../constants/app_spacing.dart' show AppSpacing, AppRadius;

/// A lightweight shimmer effect built without third-party packages,
/// so it works even before `shimmer` is added to pubspec.
class SkeletonBox extends StatefulWidget {
  final double height;
  final double width;
  final BorderRadius? borderRadius;

  const SkeletonBox({
    super.key,
    this.height = 16,
    this.width = double.infinity,
    this.borderRadius,
  });

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF262E3F)
        : const Color(0xFFE7EBF1);
    final highlight = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF323C52)
        : const Color(0xFFF4F6F9);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          height: widget.height,
          width: widget.width,
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius ?? BorderRadius.circular(6),
            gradient: LinearGradient(
              begin: Alignment(-1 + _controller.value * 2, 0),
              end: Alignment(1 + _controller.value * 2, 0),
              colors: [base, highlight, base],
            ),
          ),
        );
      },
    );
  }
}

/// Skeleton for a list card (customer/product/quotation cards share this shape).
class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonBox(height: 16, width: 160),
          const SizedBox(height: 10),
          const SkeletonBox(height: 12, width: 120),
          const SizedBox(height: 10),
          Row(
            children: const [
              SkeletonBox(height: 22, width: 60, borderRadius: BorderRadius.all(Radius.circular(999))),
              SizedBox(width: 8),
              SkeletonBox(height: 22, width: 60, borderRadius: BorderRadius.all(Radius.circular(999))),
            ],
          ),
        ],
      ),
    );
  }
}
