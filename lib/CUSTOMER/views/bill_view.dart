import 'package:flutter/material.dart';
import 'package:pdam/CUSTOMER/services/customer_services.dart';
import 'package:pdam/CUSTOMER/views/home_view.dart';
import 'package:pdam/CUSTOMER/views/payment_page.dart';
import 'package:pdam/CUSTOMER/views/payment_sukses.dart';
import 'package:pdam/CUSTOMER/views/profile_view.dart';

class CustomerBillView extends StatefulWidget {
  final String token;
  const CustomerBillView({super.key, required this.token});

  @override
  State<CustomerBillView> createState() => _CustomerBillViewState();
}

class _CustomerBillViewState extends State<CustomerBillView> {
  List<dynamic> bills = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadBills();
  }
Future<void> loadBills() async {
  print("LOAD BILL MULAI");

  setState(() {
    isLoading = true;
    errorMessage = null;
  });

  try {
    final response =
        await CustomerService.getBills(widget.token);

    print("RESPON API:");
    print(response);

    setState(() {
      bills = response["data"] ?? [];
      isLoading = false;
    });

    print("JUMLAH BILL = ${bills.length}");
  } catch (e) {
    print("ERROR BILL = $e");

    setState(() {
      isLoading = false;
      errorMessage = "Gagal memuat tagihan";
    });
  }
}

  String formatRupiah(int? amount) {
    if (amount == null) return "Rp 0";
    return "Rp ${amount.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE7F3),
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  Image.asset("assets/logopdam.png", width: 35, height: 35),
                  const SizedBox(width: 8),
                  const Text(
                    "PDAM Mobile",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications_none, color: Colors.black87),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Tagihan Pelanggan",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Tampilkan semua daftar penggunaan air dan status pembayaran",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 20),

                    // List Tagihan
                    Expanded(
                      child: isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : errorMessage != null
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.error_outline,
                                    size: 60,
                                    color: Colors.red,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(errorMessage!),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: loadBills,
                                    child: const Text("Coba Lagi"),
                                  ),
                                ],
                              ),
                            )
                          : bills.isEmpty
                          ? const Center(
                              child: Text(
                                "Belum ada tagihan",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          : ListView.separated(
                              itemCount: bills.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 14),
                              itemBuilder: (context, index) {
                                final bill = bills[index];
                                final bool isPaid = bill["paid"] == true;

                                return InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  onTap: () async {
                                    if (!isPaid) {
                                      final result = await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => CustomerPaymentView(
                                            token: widget.token,
                                            bill: bill,
                                          ),
                                        ),
                                      );

                                      if (result == true) {
                                        loadBills();
                                      }
                                    } else {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              CustomerPaymentSuccessView(
                                                bill: bill,
                                                payment: bill["payment"],
                                              ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      children: [
                                        // Nama + Status
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                bill["customer"]?["name"] ??
                                                    "-",
                                                style: const TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 6,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: isPaid
                                                    ? Colors.green.withOpacity(
                                                        0.15,
                                                      )
                                                    : Colors.red.withOpacity(
                                                        0.15,
                                                      ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                isPaid
                                                    ? "Lunas"
                                                    : "Belum Bayar",
                                                style: TextStyle(
                                                  color: isPaid
                                                      ? Colors.green
                                                      : Colors.red,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        const Divider(height: 1, thickness: 1),
                                        const SizedBox(height: 12),

                                        // Pemakaian & Total
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const Text(
                                                    "Pemakaian",
                                                    style: TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${bill["usage_value"] ?? 0} m³",
                                                    style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  const Text(
                                                    "Total Tagihan",
                                                    style: TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                  Text(
                                                    formatRupiah(
                                                      bill["amount"],
                                                    ),
                                                    style: const TextStyle(
                                                      fontSize: 17,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: Colors.blue,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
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
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => CustomerHomeView(token: widget.token),
              ),
            );
          } else if (index == 2) {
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
}
