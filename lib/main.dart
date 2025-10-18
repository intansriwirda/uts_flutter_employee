import 'package:flutter/material.dart';
import 'package:flutter_uts/screens/add_employee_screen.dart';
import 'package:flutter_uts/screens/edit_employee_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/employee_list_screen.dart';
import 'screens/employee_detail_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Kepegawaian',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginScreen(), // <- Gunakan ini
      routes: {
        '/employee': (context) => const EmployeeListScreen(),
        '/addEmployee': (context) => const AddEmployeeScreen(),
        '/editEmployee': (context) => const EditEmployeeScreen(),
        '/employeeDetail': (context) => const EmployeeDetailScreen(),
      },

    );
  }
}
