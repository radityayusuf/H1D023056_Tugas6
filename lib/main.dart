import 'package:flutter/material.dart';
import 'package:h1d023056_tugas6/ui/form_data.dart'; // Sesuaikan nama project

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 6 - Data Passing',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      home: const FormDataView(), // Mulai dengan halaman form
      debugShowCheckedModeBanner: false,
    );
  }
}
