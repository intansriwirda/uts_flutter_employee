import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_uts/models/employee_model.dart';
import 'package:http/http.dart' as http;

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  List employees = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchEmployees();
  }

  Future<void> fetchEmployees() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(
        Uri.parse('http://192.168.110.128:8085/employees_read.php'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          setState(() {
            employees = data['data'];
          });
        } else {
          showError(data['message']);
        }
      } else {
        showError('Gagal memuat data pegawai');
      }
    } catch (e) {
      showError('Gagal terhubung ke server: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> deleteEmployee(String id) async {
    try {
      final response = await http.post(
        Uri.parse('http://192.168.110.128:8085/employees_delete.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'id': id}),
      );

      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        await fetchEmployees();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data pegawai berhasil dihapus')),
        );
      } else {
        showError(data['message']);
      }
    } catch (e) {
      showError('Gagal menghapus data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Daftar Pegawai'),
        backgroundColor: Colors.teal,
        elevation: 3,
      ),
      body: RefreshIndicator(
        onRefresh: fetchEmployees,
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : employees.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada data pegawai',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: employees.length,
                    itemBuilder: (context, index) {
                      final emp = employees[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: CircleAvatar(
                            radius: 26,
                            backgroundColor: Colors.teal.shade100,
                            child: const Icon(Icons.person, color: Colors.teal),
                          ),
                          title: Text(
                            emp['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(emp['position']),
                              const SizedBox(height: 4),
                              Text(
                                emp['email'],
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/employeeDetail',
                              arguments: Employee.fromJson(emp),
                            );
                          },
                          trailing: Wrap(
                            spacing: 6,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit,
                                    color: Colors.blueAccent),
                                onPressed: () async {
                                  final result = await Navigator.pushNamed(
                                    context,
                                    '/editEmployee',
                                    arguments: Employee.fromJson(emp),
                                  );

                                  // ✅ kalau berhasil update, refresh list
                                  if (result == true) {
                                    await fetchEmployees();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              'Data pegawai berhasil diperbarui')),
                                    );
                                  }
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.redAccent),
                                onPressed: () =>
                                    deleteEmployee(emp['id'].toString()),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result =
              await Navigator.pushNamed(context, '/addEmployee');
          if (result == true) {
            await fetchEmployees();
          }
        },
        backgroundColor: Colors.teal,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Pegawai'),
      ),
    );
  }
}
