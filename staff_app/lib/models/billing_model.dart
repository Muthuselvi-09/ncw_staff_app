enum BillStatus { active, draft, cancelled }

/// Shared by Quotation and Estimation — same shape, different [type] label.
class BillDocument {
  final String id;
  final String billNumber;
  final String customerName;
  final String agentName;
  final DateTime billDate;
  final double billValue;
  final String billQty;
  final String creator;
  final BillStatus status;
  final String type; // 'Quotation' | 'Estimation'

  const BillDocument({
    required this.id,
    required this.billNumber,
    required this.customerName,
    required this.agentName,
    required this.billDate,
    required this.billValue,
    required this.billQty,
    required this.creator,
    required this.status,
    required this.type,
  });
}

class StockAdjustment {
  final String id;
  final String adjustmentNumber;
  final DateTime date;
  final String totalQty;
  final String remarks;
  final String createdBy;

  const StockAdjustment({
    required this.id,
    required this.adjustmentNumber,
    required this.date,
    required this.totalQty,
    required this.remarks,
    required this.createdBy,
  });
}
