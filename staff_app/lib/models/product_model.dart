class Product {
  final String id;
  final String name;
  final String code;
  final String category;
  final String unit;
  final double price;
  final int currentStock;
  final bool stockMaintain;
  final bool negativeStock;
  final String? description;

  const Product({
    required this.id,
    required this.name,
    required this.code,
    required this.category,
    required this.unit,
    required this.price,
    required this.currentStock,
    required this.stockMaintain,
    required this.negativeStock,
    this.description,
  });

  bool get isLowOrNegative => currentStock < 0;
}
