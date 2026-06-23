import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "https://learn.smktelkom-mlg.sch.id/pdam";

  static const String appKey =
      "f4eb126a142a4e58f5642d6879322140e2062bdb";

  // =========================
  // LOGIN
  // =========================
  static Future<Map<String, dynamic>>
      login(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth"),
      headers: {
        "Content-Type": "application/json",
        "app-key": appKey,
      },
      body: jsonEncode({
        "username": username,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  // =========================
  // CUSTOMER PROFILE
  // =========================
  static Future<Map<String, dynamic>>
      getCustomerProfile(
    String token,
  ) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/customers/me",
      ),
      headers: {
        "Authorization":
            "Bearer $token",
        "app-key": appKey,
      },
    );

    return jsonDecode(response.body);
  }

  // =========================
  // ADMIN PROFILE
  // =========================
  static Future<Map<String, dynamic>>
      getAdminProfile(
    String token,
  ) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/admins/me",
      ),
      headers: {
        "Authorization":
            "Bearer $token",
        "app-key": appKey,
      },
    );

    return jsonDecode(response.body);
  }

  // =========================
  // CREATE BILL
  // =========================
  static Future<Map<String, dynamic>>
      createBill({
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
        "Content-Type":
            "application/json",
        "Authorization":
            "Bearer $token",
        "app-key": appKey,
      },
      body: jsonEncode({
        "customer_id": customerId,
        "month": month,
        "year": year,
        "measurement_number":
            measurementNumber,
        "usage_value": usageValue,
      }),
    );

    return jsonDecode(response.body);
  }

  // =========================
  // SHOW BILL CUSTOMER
  // =========================
  static Future<Map<String, dynamic>>
      getBillsCustomer(
    String token,
  ) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/bills/me?page=1&quantity=10&search=",
      ),
      headers: {
        "Authorization":
            "Bearer $token",
        "app-key": appKey,
      },
    );

    return jsonDecode(response.body);
  }

  // =========================
  // SHOW BILL ADMIN
  // =========================
  static Future<Map<String, dynamic>>
    getBillsAdmin(
  String token,
) async {
  final response = await http.get(
    Uri.parse(
      "$baseUrl/bills?page=1&quantity=10&search=",
    ),
    headers: {
      "Authorization": "Bearer $token",
      "app-key": appKey,
    },
  );

  return jsonDecode(response.body);
}
    // =========================
  // UPDATE ADMIN PROFILE
  // =========================
  static Future<Map<String, dynamic>> updateAdminProfile({
    required String token,
    required int adminId,
    required String name,
    required String email,
    required String phone,
  }) async {
    final response = await http.put(
      Uri.parse("$baseUrl/admins/$adminId"),   // Sesuaikan endpoint jika berbeda
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
        "app-key": appKey,
      },
      body: jsonEncode({
        "name": name,
        "email": email,
        "phone": phone,
      }),
    );

    return jsonDecode(response.body);
  }
}