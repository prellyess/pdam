import 'package:flutter/material.dart';
import 'package:pdam/services/api_services.dart';
import 'package:pdam/ADMIN/models/bill_models.dart';

class EditBillView extends StatefulWidget {
  final String token;
  final BillModel bill;

  const EditBillView({
    super.key,
    required this.token,
    required this.bill,
  });

  @override
  State<EditBillView> createState() => _EditBillViewState();
}

class _EditBillViewState extends State<EditBillView> {
  final meterController = TextEditingController();
  final usageController = TextEditingController();
  final yearController = TextEditingController();

  String selectedMonth = "Okt";

  final List<String> months = [
    "Jan", "Feb", "Mar", "Apr", "Mei", "Jun",
    "Jul", "Agu", "Sep", "Okt", "Nov", "Des",
  ];

  @override
  void initState() {
    super.initState();

    // Isi data dari BillModel
    meterController.text = ""; // Belum ada field measurementNumber di model
    usageController.text = widget.bill.usageValue.toString();
    yearController.text = widget.bill.year.toString();

    // Set bulan
    int monthIndex = widget.bill.month - 1;
    if (monthIndex >= 0 && monthIndex < months.length) {
      selectedMonth = months[monthIndex];
    }
  }

  @override
  void dispose() {
    meterController.dispose();
    usageController.dispose();
    yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdfe4ee),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset("assets/logopdam.png", width: 28, height: 28),
            const SizedBox(width: 8),
            const Text(
              "PDAM Mobile",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Perbarui Detail Tagihan",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Ubah data pengguna atau hapus catatan penagihan",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Form Edit
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedMonth,
                          decoration: const InputDecoration(labelText: "Bulan"),
                          items: months.map((e) {
                            return DropdownMenuItem(value: e, child: Text(e));
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => selectedMonth = value);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: yearController,
                          decoration: const InputDecoration(labelText: "Tahun"),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    controller: meterController,
                    decoration: const InputDecoration(
                      labelText: "Nomor pengukuran meteran",
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    controller: usageController,
                    decoration: const InputDecoration(
                      labelText: "Nilai penggunaan (m³)",
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Warning Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber, color: Colors.red),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Tindakan ini tidak dapat dibatalkan dan akan menghapus riwayat penagihan untuk pelanggan.",
                     style: TextStyle(color: const Color(0xFFD32F2F)), // Merah shade700
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Tombol Hapus Tagihan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: _deleteBill,
                child: const Text("Hapus Tagihan"),
              ),
            ),

            const SizedBox(height: 20),

            // Informasi Pelanggan
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Informasi Pelanggan",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Text(widget.bill.customerName),
                  const SizedBox(height: 10),
                  Text(widget.bill.customerNumber),
                  const Divider(),
                  const SizedBox(height: 10),
                  const Text(
                    "Harga yang dihitung",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Rp ${widget.bill.amount}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Harga tidak otomatis diterapkan",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tombol Perbarui
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: _updateBill,
                child: const Text("Perbarui Tagihan"),
              ),
            ),

            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Buang Perubahan"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi Hapus Tagihan
  Future<void> _deleteBill() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Tagihan"),
        content: const Text("Yakin ingin menghapus tagihan ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      final result = await ApiService.deleteBill(
        token: widget.token,
        billId: widget.bill.id,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result["message"] ?? "Tagihan berhasil dihapus")),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  // Fungsi Update Tagihan
  Future<void> _updateBill() async {
    try {
      final result = await ApiService.updateBill(
        token: widget.token,
        billId: widget.bill.id,
        month: months.indexOf(selectedMonth) + 1,
        year: int.parse(yearController.text),
        measurementNumber: meterController.text,
        usageValue: int.parse(usageController.text),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result["message"] ?? "Tagihan berhasil diperbarui")),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }
}