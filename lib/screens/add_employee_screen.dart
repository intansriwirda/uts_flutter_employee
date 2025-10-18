import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddEmployeeScreen extends StatefulWidget {
  const AddEmployeeScreen({super.key});

  @override
  State<AddEmployeeScreen> createState() => _AddEmployeeScreenState();
}

class _AddEmployeeScreenState extends State<AddEmployeeScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController name = TextEditingController();
  final TextEditingController position = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController address = TextEditingController();

  Future<void> saveEmployee() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final response = await http.post(
        Uri.parse('http://192.168.110.128:8085/employees_create.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name.text,
          'position': position.text,
          'phone': phone.text,
          'email': email.text,
          'address': address.text,
        }),
      );

      final data = jsonDecode(response.body);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data['message'] ?? 'Gagal menambahkan')),
      );

      if (data['message'] != null) Navigator.pop(context);
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Pegawai')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: name, decoration: const InputDecoration(labelText: 'Nama'), validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
              TextFormField(controller: position, decoration: const InputDecoration(labelText: 'Jabatan')),
              TextFormField(controller: phone, decoration: const InputDecoration(labelText: 'No. Telepon')),
              TextFormField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
              TextFormField(controller: address, decoration: const InputDecoration(labelText: 'Alamat')),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: saveEmployee, child: const Text('Simpan')),
            ],
          ),
        ),
      ),
    );
  }
}
