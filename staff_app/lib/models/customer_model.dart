class Customer {
  final String id;
  final String name;
  final String phone;
  final String? alternatePhone;
  final String address;
  final String city;
  final String district;
  final String state;
  final String pincode;
  final String? gstNumber;
  final String? email;
  final String? remarks;
  final DateTime createdDate;
  final bool isActive;

  const Customer({
    required this.id,
    required this.name,
    required this.phone,
    this.alternatePhone,
    required this.address,
    required this.city,
    required this.district,
    required this.state,
    required this.pincode,
    this.gstNumber,
    this.email,
    this.remarks,
    required this.createdDate,
    this.isActive = true,
  });
}
