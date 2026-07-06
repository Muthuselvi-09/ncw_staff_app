class LineItem {
  LineItem({
    required this.id,
    required this.productName,
    required this.qty,
    required this.unit,
    required this.ratePerQty,
    required this.ratePerUnit,
  });

  final String id;
  String productName;
  double qty;
  String unit;
  double ratePerQty;
  double ratePerUnit;

  double get amount => qty * ratePerQty;
}

class ChargeLine {
  ChargeLine({required this.id, required this.type, required this.value});
  final String id;
  String type;
  double value;
}

class StockAdjustmentItem {
  StockAdjustmentItem({
    required this.id,
    required this.product,
    required this.unit,
    required this.qty,
    required this.action,
  });

  final String id;
  final String product;
  final String unit;
  final double qty;
  final String action;
}
