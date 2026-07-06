import '../models/customer_model.dart';
import '../models/product_model.dart';
import '../models/billing_model.dart';

/// All data here is static mock data for the UI-only phase.
/// When backend integration begins, this file is deleted and repositories
/// swap in real API calls — no screen code changes.
class MockData {
  MockData._();

  static final List<Customer> customers = [
    Customer(
      id: 'c1',
      name: 'Sri Karunai Crackers',
      phone: '8248914499',
      address: '12 Market Street',
      city: 'Sivakasi',
      district: 'Virudhunagar',
      state: 'Tamil Nadu',
      pincode: '626123',
      gstNumber: '33ABCDE1234F1Z5',
      email: 'karunai@example.com',
      createdDate: DateTime(2026, 6, 1),
    ),
    Customer(
      id: 'c2',
      name: 'Praveen Salem',
      phone: '9363206589',
      address: '45 Fort Road',
      city: 'Salem',
      district: 'Salem',
      state: 'Tamil Nadu',
      pincode: '636001',
      createdDate: DateTime(2026, 6, 3),
    ),
    Customer(
      id: 'c3',
      name: 'Thirumurugan Fire Works',
      phone: '6380362112',
      address: 'Tiruppur Main Road',
      city: 'Tiruppur',
      district: 'Tiruppur',
      state: 'Tamil Nadu',
      pincode: '641601',
      createdDate: DateTime(2026, 6, 5),
    ),
    Customer(
      id: 'c4',
      name: 'Deepthi Naveen',
      phone: '9880496343',
      address: 'Dodaballpur Cross',
      city: 'Dodaballapur',
      district: 'Bengaluru Rural',
      state: 'Karnataka',
      pincode: '561203',
      createdDate: DateTime(2026, 6, 10),
      isActive: false,
    ),
    Customer(
      id: 'c5',
      name: 'Akshaya Stickers and Crackers',
      phone: '7598221801',
      address: 'Anuppankulam',
      city: 'Anuppankulam',
      district: 'Virudhunagar',
      state: 'Tamil Nadu',
      pincode: '626001',
      createdDate: DateTime(2026, 6, 12),
    ),
  ];

  static final List<Product> products = [
    Product(
      id: 'p1',
      name: '6" Single Super Heroes Series (Exclusive)',
      code: 'NC-MB-001',
      category: 'Night Comets',
      unit: 'Box',
      price: 850,
      currentStock: -2,
      stockMaintain: true,
      negativeStock: true,
    ),
    Product(
      id: 'p2',
      name: 'Grand Opening 5*10 Crackling Multi Colour Shots',
      code: 'CC-MB-002',
      category: 'Cermonial Colour Night',
      unit: 'Box',
      price: 1200,
      currentStock: 2,
      stockMaintain: true,
      negativeStock: true,
    ),
    Product(
      id: 'p3',
      name: 'Natchiyar (45 Item)',
      code: 'GB-003',
      category: 'SVA Gift Box',
      unit: 'Box',
      price: 3200,
      currentStock: -4,
      stockMaintain: true,
      negativeStock: true,
    ),
    Product(
      id: 'p4',
      name: '7 Hills (41 Item)',
      code: 'GB-004',
      category: 'SVA Gift Box',
      unit: 'Box',
      price: 2900,
      currentStock: -3,
      stockMaintain: true,
      negativeStock: true,
    ),
    Product(
      id: 'p5',
      name: 'Gold (27 Item)',
      code: 'GB-005',
      category: 'SVA Gift Box',
      unit: 'Box',
      price: 1800,
      currentStock: -3,
      stockMaintain: true,
      negativeStock: false,
    ),
  ];

  static final List<BillDocument> quotations = [];

  static final List<BillDocument> estimations = [
    BillDocument(
      id: 'e1',
      billNumber: 'EST035/26-27',
      customerName: 'Sri Karunai Crackers - 8248914499',
      agentName: 'Direct',
      billDate: DateTime(2026, 7, 3),
      billValue: 3672,
      billQty: '2 Case',
      creator: 'NCW Fireworks Retail',
      status: BillStatus.active,
      type: 'Estimation',
    ),
    BillDocument(
      id: 'e2',
      billNumber: 'EST034/26-27',
      customerName: 'Praveen Salem - 9363206589',
      agentName: 'Direct',
      billDate: DateTime(2026, 7, 3),
      billValue: 83682,
      billQty: '2078 Case',
      creator: 'NCW Fireworks Retail',
      status: BillStatus.active,
      type: 'Estimation',
    ),
    BillDocument(
      id: 'e3',
      billNumber: 'EST033/26-27',
      customerName: 'Praveen Salem - 9363206589',
      agentName: 'Direct',
      billDate: DateTime(2026, 7, 3),
      billValue: 39486,
      billQty: '178 Case',
      creator: 'NCW Fireworks Retail',
      status: BillStatus.active,
      type: 'Estimation',
    ),
    BillDocument(
      id: 'e4',
      billNumber: 'EST032/26-27',
      customerName: 'Thirumurugan Fire Works - 6380362112 (Tiruppur)',
      agentName: 'Direct',
      billDate: DateTime(2026, 7, 3),
      billValue: 43795,
      billQty: '804 Case',
      creator: 'NCW Fireworks Retail',
      status: BillStatus.draft,
      type: 'Estimation',
    ),
  ];

  static final List<StockAdjustment> stockAdjustments = [
    StockAdjustment(
      id: 's1',
      adjustmentNumber: 'STA010/26-27',
      date: DateTime(2026, 6, 15),
      totalQty: '2 Pcs',
      remarks: 'Old Stock',
      createdBy: 'NCW Fireworks Retail',
    ),
  ];

  // Dashboard KPIs
  static int get totalCustomers => customers.length;
  static int get totalProducts => products.length;
  static int get todaysQuotations => quotations.length;
  static int get todaysEstimations => estimations.length;
  static int get totalStockItems => products.fold(0, (sum, p) => sum + p.currentStock);
  static int get pendingBills => estimations.where((e) => e.status == BillStatus.draft).length;

  static const List<String> agents = [
    'Ravi Kumar',
    'Suresh Babu',
    'Anitha Raj',
    'Vignesh M',
    'Priya Sharma',
  ];

  static const List<String> parties = [
    'Sri Lakshmi Textiles',
    'Kumar Traders',
    'Sundaram Fireworks',
    'Anand Enterprises',
    'Meena Stores',
  ];

  static const List<String> states = [
    'Tamil Nadu',
    'Kerala',
    'Karnataka',
    'Andhra Pradesh',
    'Telangana',
  ];

  static const Map<String, List<String>> districtsByState = {
    'Tamil Nadu': ['Virudhunagar', 'Madurai', 'Chennai', 'Coimbatore', 'Sivakasi'],
    'Kerala': ['Ernakulam', 'Kozhikode', 'Thrissur'],
    'Karnataka': ['Bengaluru Urban', 'Mysuru', 'Mangaluru'],
    'Andhra Pradesh': ['Guntur', 'Krishna', 'Visakhapatnam'],
    'Telangana': ['Hyderabad', 'Warangal'],
  };

  static const Map<String, List<String>> citiesByDistrict = {
    'Sivakasi': ['Sivakasi', 'Sattur', 'Rajapalayam'],
    'Virudhunagar': ['Virudhunagar', 'Aruppukottai'],
    'Madurai': ['Madurai', 'Melur'],
    'Chennai': ['Chennai', 'Tambaram'],
    'Coimbatore': ['Coimbatore', 'Pollachi'],
    'Ernakulam': ['Kochi', 'Aluva'],
    'Kozhikode': ['Kozhikode', 'Vadakara'],
    'Thrissur': ['Thrissur', 'Chalakudy'],
    'Bengaluru Urban': ['Bengaluru'],
    'Mysuru': ['Mysuru'],
    'Mangaluru': ['Mangaluru'],
    'Guntur': ['Guntur'],
    'Krishna': ['Vijayawada'],
    'Visakhapatnam': ['Visakhapatnam'],
    'Hyderabad': ['Hyderabad'],
    'Warangal': ['Warangal'],
  };

  static const List<String> identifications = ['Aadhaar', 'PAN', 'Voter ID', 'GST Certificate'];

  static const List<String> categories = [
    'Sparklers',
    'Ground Chakkar',
    'Flower Pots',
    'Rockets',
    'Fancy Items',
    'Gift Boxes',
  ];

  static const List<String> units = ['PCS', 'BOX', 'KG', 'DOZEN', 'PACKET', 'BUNDLE'];

  static const List<String> priceLists = ['Wholesale Price List', 'Retail Price List', 'Dealer Price List'];

  static const List<String> stockActions = ['Add Stock', 'Reduce Stock', 'Damage', 'Return'];

  static const List<String> chargeTypes = ['Transport', 'Packing', 'Loading', 'Insurance', 'Other'];

  static const List<Map<String, dynamic>> productsJson = [
    {'name': 'Deluxe Sparklers 7"', 'unit': 'BOX', 'rate': 145.0, 'category': 'Sparklers'},
    {'name': 'Ground Chakkar Mini', 'unit': 'PCS', 'rate': 22.0, 'category': 'Ground Chakkar'},
    {'name': 'Flower Pot Deluxe', 'unit': 'PCS', 'rate': 65.0, 'category': 'Flower Pots'},
    {'name': 'Sky Shot Rocket 12 Shots', 'unit': 'BOX', 'rate': 480.0, 'category': 'Fancy Items'},
    {'name': 'Gift Box Combo Standard', 'unit': 'BOX', 'rate': 999.0, 'category': 'Gift Boxes'},
    {'name': 'Colour Fountain', 'unit': 'PCS', 'rate': 55.0, 'category': 'Fancy Items'},
  ];
}

