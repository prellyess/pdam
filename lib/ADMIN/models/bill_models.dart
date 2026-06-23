class BillModel {
  final int id;
  final String customerName;
  final String customerNumber;
  final String address;

  final int amount;
  final bool paid;

  final int month;
  final int year;
  final int usageValue;

  BillModel({
    required this.id,
    required this.customerName,
    required this.customerNumber,
    required this.address,
    required this.amount,
    required this.paid,
    required this.month,
    required this.year,
    required this.usageValue,
  });
  factory BillModel.fromJson(Map<String, dynamic> json) {
  final customer = json["customer"] ?? {};

  return BillModel(
    id: json["id"] ?? 0,
    customerName: customer["name"]?.toString() ?? "-",
    customerNumber: customer["customer_number"]?.toString() ?? "-",
    address: customer["address"]?.toString() ?? "-",
    amount: json["amount"] ?? json["price"] ?? 0,
    paid: json["paid"] ?? false,
    month: json["month"] ?? 0,
    year: json["year"] ?? 0,
    usageValue: json["usage_value"] ?? 0,
  );
}
  }
