import 'package:flutter/material.dart';
import 'package:pdam/services/api_services.dart';

class AddCustomerView extends StatefulWidget {
  final String token;

  const AddCustomerView({super.key, required this.token});

  @override
  State<AddCustomerView> createState() => _AddCustomerViewState();
}

class _AddCustomerViewState extends State<AddCustomerView> {
  final _formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final customerNumberController = TextEditingController();

  bool isLoading = false;

  Future<void> saveCustomer() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => isLoading = true);

    try {
      final result = await ApiService.createCustomer(
        token: widget.token,
        username: usernameController.text.trim(),
        password: passwordController.text.trim(),
        customerNumber: customerNumberController.text.trim(),
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        serviceId: 1384,
      );

      print(result);

      if (!mounted) return;

      if (result["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Customer berhasil ditambahkan")),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result["message"] ?? "Gagal menambahkan customer"),
          ),
        );
      }
    } catch (e) {
      print("Error: $e");
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    customerNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdfe4ee),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Tambahkan Customer Baru",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    TextFormField(
                      controller: usernameController,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? "Username wajib diisi"
                          : null,
                      decoration: const InputDecoration(labelText: "Username"),
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? "Password wajib diisi"
                          : null,
                      decoration: const InputDecoration(labelText: "Password"),
                    ),

                    const SizedBox(height: 15),
                    TextFormField(
                      controller: nameController,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? "Nama customer wajib diisi"
                          : null,
                      decoration: const InputDecoration(
                        labelText: "Nama Customer",
                      ),
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: customerNumberController,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? "Nomor pelanggan wajib diisi"
                          : null,
                      decoration: const InputDecoration(
                        labelText: "Nomor Pelanggan",
                      ),
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Nomor HP wajib diisi";
                        }
                        if (value.length < 10) {
                          return "Nomor HP tidak valid";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(labelText: "Nomor HP"),
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: addressController,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? "Alamat wajib diisi"
                          : null,
                      decoration: const InputDecoration(labelText: "Alamat"),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isLoading ? null : saveCustomer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          "Simpan Customer",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Batalkan"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          Image.asset("assets/logopdam.png", width: 30, height: 30),
          const SizedBox(width: 8),
          const Text(
            "PDAM Mobile",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
