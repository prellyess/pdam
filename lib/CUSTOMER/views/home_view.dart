import 'package:flutter/material.dart';
import 'package:pdam/CUSTOMER/services/customer_services.dart';
import 'package:pdam/CUSTOMER/views/bill_view.dart';
import 'package:pdam/CUSTOMER/views/profile_view.dart';

class CustomerHomeView extends StatefulWidget {
  final String token;

  const CustomerHomeView({super.key, required this.token});

  @override
  State<CustomerHomeView> createState() => _CustomerHomeViewState();
}

class _CustomerHomeViewState extends State<CustomerHomeView> {
  Map<String, dynamic>? customer;
  List<dynamic> bills = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final customerData = await CustomerService.getCustomerProfile(
        widget.token,
      );
      final billData = await CustomerService.getBills(widget.token);
      print(customerData);
      print(billData);

      setState(() {
        customer = customerData["data"];
        bills = billData["data"] ?? [];
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Gagal memuat data. Silakan coba lagi.";
        isLoading = false;
      });
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(errorMessage!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: loadData,
                child: const Text("Coba Lagi"),
              ),
            ],
          ),
        ),
      );
    }

    final latestBill = bills.isNotEmpty ? bills.first : null;

    return Scaffold(
      backgroundColor: const Color(0xffdfe8f3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header dengan Logo dari Assets
              Row(
                children: [
                  Image.asset(
                    'assets/logopdam.png', // Ganti sesuai nama file kamu
                    height: 40,
                    width: 40,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "PDAM Mobile",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "Selamat Datang",
                style: TextStyle(fontSize: 20, color: Colors.black54),
              ),
              Text(
                customer?["name"] ?? "-",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                customer?["service"]?["name"] ?? "",
                style: const TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 24),

              // Saldo Saat Ini
              _buildInfoCard(
                title: "Saldo Saat Ini",
                value: latestBill != null
                    ? "Rp ${latestBill["amount"] ?? 0}"
                    : "Rp 0",
                color: Colors.blue,
                textColor: Colors.white,
                isLarge: true,
              ),

              const SizedBox(height: 12),

              // Tagihan Terakhir
              _buildInfoCard(
                title: "Tagihan Terakhir",
                value: latestBill != null
                    ? "Rp ${latestBill["amount"] ?? 0}"
                    : "Rp 0",
              ),

              const SizedBox(height: 12),

              // Perkiraan Penggunaan
              _buildInfoCard(
                title: "Perkiraan Penggunaan",
                value: latestBill != null
                    ? "${latestBill["usage_value"] ?? 0} m³"
                    : "0 m³",
              ),

              const SizedBox(height: 20),

              // Grafik Placeholder
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.bar_chart, size: 80, color: Colors.blue),
                      SizedBox(height: 8),
                      Text(
                        "Grafik Penggunaan",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Bayar Tagihan",
                  style: TextStyle(fontSize: 16),
                ),
              ),

              const SizedBox(height: 12),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  backgroundColor: Colors.red.shade100,
                  foregroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text("Laporkan Masalah"),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Bills",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        onTap: (index) {
          if (index == 0) {
            return;
          }

          if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => CustomerBillView(token: widget.token),
              ),
            );
          }

          if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => CustomerProfileView(token: widget.token),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String value,
    Color color = Colors.white,
    Color textColor = Colors.black,
    bool isLarge = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: textColor.withOpacity(0.9),
              fontSize: isLarge ? 14 : 13,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: isLarge ? 32 : 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
