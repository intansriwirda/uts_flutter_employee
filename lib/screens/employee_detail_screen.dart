import 'package:flutter/material.dart';
import '../models/employee_model.dart';

class EmployeeDetailScreen extends StatelessWidget {
  const EmployeeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Employee emp = ModalRoute.of(context)!.settings.arguments as Employee;

    return Scaffold(
      appBar: AppBar(
        title: Text(emp.name ?? 'Detail Pegawai'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                Center(
                  child: Column(
                    children: [
                      const Icon(Icons.person, size: 80, color: Colors.blueAccent),
                      const SizedBox(height: 10),
                      Text(
                        emp.name ?? '-',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        emp.position ?? '-',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 30),
                _buildDetailRow(Icons.email, "Email", emp.email ?? '-'),
                _buildDetailRow(Icons.phone, "Telepon", emp.phone ?? '-'),
                _buildDetailRow(Icons.home, "Alamat", emp.address ?? '-'),
                _buildDetailRow(Icons.calendar_today, "Dibuat", emp.createdAt ?? '-'),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/editEmployee', arguments: emp);
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text("Edit Data"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(value, style: const TextStyle(color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
