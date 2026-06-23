class CustomerModel {
  final int id;
  final String customerNumber;
  final String name;
  final String phone;
  final String address;
  final String serviceName;
  final int price;

  CustomerModel({
    required this.id,
    required this.customerNumber,
    required this.name,
    required this.phone,
    required this.address,
    required this.serviceName,
    required this.price,
  });

  factory CustomerModel.fromJson(
      Map<String, dynamic> json) {
    return CustomerModel(
      id: json["id"] ?? 0,
      customerNumber:
          json["customer_number"]?.toString() ?? "",
      name:
          json["name"]?.toString() ?? "",
      phone:
          json["phone"]?.toString() ?? "",
      address:
          json["address"]?.toString() ?? "",
      serviceName:
          json["service"]?["name"]?.toString() ?? "",
      price:
          json["service"]?["price"] ?? 0,
    );
  }
}