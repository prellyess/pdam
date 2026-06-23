import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';

class CustomerService {
  static const String baseUrl =
      "https://learn.smktelkom-mlg.sch.id/pdam";

  static const String appKey =
      "f4eb126a142a4e58f5642d6879322140e2062bdb";

  // ================= CUSTOMER PROFILE =================

  static Future<Map<String, dynamic>>
      getCustomerProfile(
    String token,
  ) async {
    final response = await http.get(
      Uri.parse("$baseUrl/customers/me"),
      headers: {
        "Authorization": "Bearer $token",
        "app-key": appKey,
      },
    );

    return jsonDecode(response.body);
  }

  // ================= CUSTOMER BILLS =================

  static Future<Map<String, dynamic>>
      getBills(
    String token,
  ) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/bills/me?page=1&quantity=10&search=",
      ),
      headers: {
        "Authorization": "Bearer $token",
        "app-key": appKey,
      },
    );

    return jsonDecode(response.body);
  }
  static Future<Map<String, dynamic>>
    getCustomer(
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
static Future<Map<String, dynamic>>
    updateCustomer({
  required String token,
  required int customerId,
  required String name,
  required String phone,
  required String address,
}) async {
  final response = await http.patch(
    Uri.parse(
      "$baseUrl/customers/$customerId",
    ),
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
static Future<bool> uploadPayment({
  required String token,
  required int billId,
  required File imageFile,
}) async {

  var request = http.MultipartRequest(
    "POST",
    Uri.parse("$baseUrl/payments"),
  );

  request.headers.addAll({
    "Authorization": "Bearer $token",
    "app-key": appKey,
  });

  request.fields["bill_id"] =
      billId.toString();

  request.files.add(
    await http.MultipartFile.fromPath(
      "file",
      imageFile.path,
    ),
  );

  final response =
      await request.send();

  return response.statusCode == 201;
}
}