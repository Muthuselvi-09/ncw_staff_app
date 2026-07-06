import 'dart:ui';
import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_dropdown.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/common_widgets.dart';

class AddProductScreenV2 extends StatefulWidget {
  const AddProductScreenV2({super.key});

  @override
  State<AddProductScreenV2> createState() => _AddProductScreenV2State();
}

class _AddProductScreenV2State extends State<AddProductScreenV2> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _productCodeCtrl = TextEditingController();
  final _productNameCtrl = TextEditingController();

  // Dropdown States
  String? _selectedCategory;
  String? _selectedUnit;

  // Toggle Switches State
  bool _stockMaintain = true;
  bool _negativeStock = false;

  // Image Upload State
  String? _uploadedImagePath;
  bool _imageError = false;

  @override
  void dispose() {
    _productCodeCtrl.dispose();
    _productNameCtrl.dispose();
    super.dispose();
  }

  void _onUploadTap() {
    setState(() {
      _uploadedImagePath = 'product_image.png';
      _imageError = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Image uploaded successfully: product_image.png (mock)')),
    );
  }

  void _submitForm() {
    setState(() {
      _imageError = _uploadedImagePath == null;
    });

    if (!_formKey.currentState!.validate() || _uploadedImagePath == null) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product added successfully.')),
    );
    Navigator.of(context).pop();
  }

  void _saveDraft() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Product saved as draft.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Add Product',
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
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                children: [
                  SoftCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // 1. Category
                        AppDropdown<String>(
                          label: 'Category',
                          required: true,
                          value: _selectedCategory,
                          items: MockData.categories,
                          icon: Icons.category_rounded,
                          onChanged: (v) => setState(() => _selectedCategory = v),
                          validator: (v) => v == null ? 'Category is required' : null,
                        ),
                        const SizedBox(height: 16),

                        // 2. Product Code
                        AppTextField(
                          label: 'Product Code',
                          controller: _productCodeCtrl,
                          icon: Icons.qr_code_rounded,
                          helperText: 'Max Char : 5',
                          validator: (val) {
                            if (val != null && val.isNotEmpty && val.length > 5) {
                              return 'Maximum limit of 5 characters exceeded';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 3. Product Name
                        AppTextField(
                          label: 'Product Name',
                          controller: _productNameCtrl,
                          required: true,
                          icon: Icons.category_outlined,
                          helperText: 'Max Char : 50',
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return 'Product Name is required';
                            }
                            if (val.length > 50) {
                              return 'Product Name cannot exceed 50 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // 4. Unit
                        AppDropdown<String>(
                          label: 'Unit',
                          required: true,
                          value: _selectedUnit,
                          items: MockData.units,
                          icon: Icons.takeout_dining_rounded,
                          onChanged: (v) => setState(() => _selectedUnit = v),
                          validator: (v) => v == null ? 'Unit is required' : null,
                        ),
                        const SizedBox(height: 20),

                        // 5. Stock Maintain Toggle Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Stock Maintain',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Switch.adaptive(
                              value: _stockMaintain,
                              activeTrackColor: AppColors.primary,
                              onChanged: (val) {
                                setState(() {
                                  _stockMaintain = val;
                                });
                              },
                            ),
                          ],
                        ),
                        const Divider(height: 20, color: AppColors.border),

                        // 6. Negative stock Toggle Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Negative stock',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Switch.adaptive(
                              value: _negativeStock,
                              activeTrackColor: AppColors.primary,
                              onChanged: (val) {
                                setState(() {
                                  _negativeStock = val;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // 7. Product Image Upload Area
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Product Image (500 x 500) *',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            CustomPaint(
                              painter: DashedBorderPainter(
                                color: _imageError ? AppColors.danger : AppColors.border,
                                borderRadius: AppRadii.md,
                                strokeWidth: 1.5,
                                dashLength: 6,
                                gap: 4,
                              ),
                              child: Container(
                                height: 160,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(AppRadii.md),
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(AppRadii.md),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(AppRadii.md),
                                    onTap: _onUploadTap,
                                    child: Center(
                                      child: _uploadedImagePath != null
                                          ? Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                const Icon(
                                                  Icons.check_circle_outline_rounded,
                                                  color: Colors.green,
                                                  size: 36,
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  _uploadedImagePath!,
                                                  style: const TextStyle(
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.textPrimary,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                const Text(
                                                  'Tap to replace',
                                                  style: TextStyle(
                                                    fontSize: 11.5,
                                                    color: AppColors.textSecondary,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : const Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.cloud_upload_outlined,
                                                  color: AppColors.primary,
                                                  size: 40,
                                                ),
                                                SizedBox(height: 8),
                                                Text(
                                                  'Tap to upload image',
                                                  style: TextStyle(
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.textPrimary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (_imageError) ...[
                              const SizedBox(height: 6),
                              const Padding(
                                padding: EdgeInsets.only(left: 4),
                                child: Text(
                                  'Product Image is required',
                                  style: TextStyle(color: AppColors.danger, fontSize: 12),
                                ),
                              ),
                            ],
                            const SizedBox(height: 8),
                            const Center(
                              child: Text(
                                'Upload Size - 2 MB Only / jpg & png',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            StickyBottomBar(
              child: Row(
                children: [
                  BottomBarButton(
                    label: 'Submit',
                    variant: 'outline',
                    onPressed: _submitForm,
                  ),
                  const SizedBox(width: 12),
                  BottomBarButton(
                    label: 'Draft',
                    onPressed: _saveDraft,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double dashLength;
  final double borderRadius;

  DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.gap = 4.0,
    this.dashLength = 6.0,
    this.borderRadius = 8.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(borderRadius),
      ));

    final dashPath = _dashPath(path, dashLength, gap);
    canvas.drawPath(dashPath, paint);
  }

  Path _dashPath(Path source, double dashLength, double gap) {
    final Path dest = Path();
    for (final PathMetric metric in source.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        final double len = draw ? dashLength : gap;
        if (draw) {
          dest.addPath(
            metric.extractPath(distance, distance + len),
            Offset.zero,
          );
        }
        distance += len;
        draw = !draw;
      }
    }
    return dest;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
