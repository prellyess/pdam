import 'package:flutter/material.dart';
import 'package:pdam/CUSTOMER/models/customer_models.dart';
import 'package:pdam/services/api_services.dart';

class EditCustomerView extends StatefulWidget {
  final String token;
  final CustomerModel customer;

  const EditCustomerView({
    super.key,
    required this.token,
    required this.customer,
  });

  @override
  State<EditCustomerView> createState() => _EditCustomerViewState();
}

class _EditCustomerViewState extends State<EditCustomerView> {
  final nameController = TextEditingController();
  final customerNumberController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();

    nameController.text = widget.customer.name;
    customerNumberController.text = widget.customer.customerNumber;
    addressController.text = widget.customer.address;
    phoneController.text = widget.customer.phone;
  }

  @override
  void dispose() {
    nameController.dispose();
    customerNumberController.dispose();
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> _updateCustomer() async {
    try {
      final result = await ApiService.updateCustomer(
        token: widget.token,
        customerId: widget.customer.id,
        name: nameController.text,
        phone: phoneController.text,
        address: addressController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result["message"] ?? "Customer berhasil diperbarui"),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  Future<void> _deleteCustomer() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Customer"),
        content: const Text("Yakin ingin menghapus customer ini?"),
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
      final result = await ApiService.deleteCustomer(
        token: widget.token,
        customerId: widget.customer.id,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result["message"] ?? "Customer berhasil dihapus"),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(title: const Text("Edit Customer")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nama Customer"),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: customerNumberController,
              readOnly: true,
              decoration: const InputDecoration(labelText: "Nomor Pelanggan"),
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: addressController,
              decoration: const InputDecoration(labelText: "Alamat"),
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: "Nomor Telepon"),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _updateCustomer,
                child: const Text("Perbarui Customer"),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _deleteCustomer,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text("Hapus Customer"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
