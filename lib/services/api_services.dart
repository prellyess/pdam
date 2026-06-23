import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pdam/ADMIN/models/bill_models.dart';
import 'package:pdam/CUSTOMER/models/customer_models.dart';

class ApiService {
  static const String baseUrl = "https://learn.smktelkom-mlg.sch.id/pdam";
  static const String appKey = "f4eb126a142a4e58f5642d6879322140e2062bdb";

  // ================= LOGIN =================
  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth"),
      headers: {"Content-Type": "application/json", "app-key": appKey},
      body: jsonEncode({"username": username, "password": password}),
    );
    return jsonDecode(response.body);
  }

  // ================= CUSTOMER ME =================
  static Future<CustomerModel> getCustomerMe(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/customers/me"),
      headers: {"Authorization": "Bearer $token", "app-key": appKey},
    );
    final data = jsonDecode(response.body);
    return CustomerModel.fromJson(data["data"]);
  }

  // ================= GET CUSTOMERS (ADMIN) =================
  static Future<List<CustomerModel>> getCustomers(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/customers?page=1&quantity=50"),
      headers: {"Authorization": "Bearer $token", "app-key": appKey},
    );

    final data = jsonDecode(response.body);
    List listData = data["data"] ?? [];
    return listData.map((e) => CustomerModel.fromJson(e)).toList();
  }

  // ================= CREATE CUSTOMER =================
  static Future<Map<String, dynamic>> createCustomer({
    required String token,
    required String username,
    required String password,
    required String customerNumber,
    required String name,
    required String phone,
    required String address,
    required int serviceId,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/customers"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
        "app-key": appKey,
      },
      body: jsonEncode({
        "username": username,
        "password": password,
        "customer_number": customerNumber,
        "name": name,
        "phone": phone,
        "address": address,
        "service_id": serviceId,
      }),
    );

    return jsonDecode(response.body);
  }

  // ================= UPDATE CUSTOMER =================
  static Future<Map<String, dynamic>> updateCustomer({
    required String token,
    required int customerId,
    required String name,
    required String phone,
    required String address,
  }) async {
    final response = await http.patch(
      Uri.parse("$baseUrl/customers/$customerId"),
      headers: {
        "Authorization": "Bearer $token",
        "app-key": appKey,
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "phone": phone,
        "address": address,
      }),
    );

    return jsonDecode(response.body);
  }

  // ================= DELETE CUSTOMER =================
  static Future<Map<String, dynamic>> deleteCustomer({
    required String token,
    required int customerId,
  }) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/customers/$customerId"),
      headers: {"Authorization": "Bearer $token", "app-key": appKey},
    );

    return jsonDecode(response.body);
  }

  // ================= GET BILLS =================
  static Future<List<BillModel>> getBills(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/bills/me?page=1&quantity=10&search="),
      headers: {"Authorization": "Bearer $token", "app-key": appKey},
    );

    final data = jsonDecode(response.body);
    List listData = data["data"] ?? [];
    return listData.map((e) => BillModel.fromJson(e)).toList();
  }

  static Future<List<BillModel>> getBillsAdmin(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/bills?page=1&quantity=10&search="),
      headers: {"Authorization": "Bearer $token", "app-key": appKey},
    );

    final data = jsonDecode(response.body);
    List listData = data["data"] ?? [];
    return listData.map((e) => BillModel.fromJson(e)).toList();
  }

  // ================= CREATE BILL =================
  static Future<Map<String, dynamic>> createBill({
    required String token,
    required int customerId,
    required int month,
    required int year,
    required String measurementNumber,
    required int usageValue,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/bills"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
        "app-key": appKey,
      },
      body: jsonEncode({
        "customer_id": customerId,
        "month": month,
        "year": year,
        "measurement_number": measurementNumber,
        "usage_value": usageValue,
      }),
    );

    return jsonDecode(response.body);
  }
  // =========================
// UPDATE BILL
// =========================

static Future<Map<String, dynamic>> updateBill({
  required String token,
  required int billId,
  required int month,
  required int year,
  required String measurementNumber,
  required int usageValue,
}) async {
  final response = await http.patch(
    Uri.parse("$baseUrl/bills/$billId"),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
      "app-key": appKey,
    },
    body: jsonEncode({
      "month": month,
      "year": year,
      "measurement_number": measurementNumber,
      "usage_value": usageValue,
    }),
  );

  return jsonDecode(response.body);
}

// =========================
// DELETE BILL
// =========================

static Future<Map<String, dynamic>> deleteBill({
  required String token,
  required int billId,
}) async {
  final response = await http.delete(
    Uri.parse("$baseUrl/bills/$billId"),
    headers: {
      "Authorization": "Bearer $token",
      "app-key": appKey,
    },
  );

  return jsonDecode(response.body);
}
static Future<Map<String, dynamic>> getAdminProfile(
  String token,
) async {
  final response = await http.get(
    Uri.parse("$baseUrl/admins/me"),
    headers: {
      "Authorization": "Bearer $token",
      "app-key": appKey,
    },
  );

  return jsonDecode(response.body);
}
static Future<Map<String, dynamic>> AdminProfile(
  String token,
) async {
  final response = await http.get(
    Uri.parse("$baseUrl/admins/me"),
    headers: {
      "Authorization": "Bearer $token",
      "app-key": appKey,
    },
  );

  return jsonDecode(response.body);
}

static Future<Map<String, dynamic>> updateAdmin({
  required String token,
  required int adminId,
  required String name,
  required String phone,
}) async {
  final response = await http.patch(
    Uri.parse("$baseUrl/admins/$adminId"),
    headers: {
      "Authorization": "Bearer $token",
      "app-key": appKey,
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "name": name,
      "phone": phone,
    }),
  );

  return jsonDecode(response.body);
}

}