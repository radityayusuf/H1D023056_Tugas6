import 'package:flutter/material.dart';
import 'package:h1d023056_tugas6/ui/tampil_data.dart'; // Import halaman tampil data

class FormDataView extends StatefulWidget {
  const FormDataView({super.key});

  @override
  State<FormDataView> createState() => _FormDataViewState();
}

class _FormDataViewState extends State<FormDataView> {
  // Buat controller untuk setiap TextField
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _tahunLahirController = TextEditingController();

  // GlobalKey untuk validasi form
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Bersihkan controller saat widget tidak lagi digunakan
    _namaController.dispose();
    _nimController.dispose();
    _tahunLahirController.dispose();
    super.dispose();
  }

  void _kirimData() {
    // Validasi form
    if (_formKey.currentState!.validate()) {
      // Jika valid, ambil data dari controller
      String nama = _namaController.text;
      String nim = _nimController.text;
      String tahunLahir = _tahunLahirController.text;

      // Navigasi ke halaman TampilDataView sambil mengirim data
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              TampilDataView(nama: nama, nim: nim, tahunLahir: tahunLahir),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Input Data')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey, // Pasang GlobalKey ke Form
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.person_add_alt_1,
                  size: 80,
                  color: Colors.blue,
                ),
                const SizedBox(height: 24),

                // Field untuk Nama
                TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Lengkap',
                    hintText: 'Masukkan nama Anda',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Field untuk NIM
                TextFormField(
                  controller: _nimController,
                  decoration: const InputDecoration(
                    labelText: 'NIM',
                    hintText: 'Masukkan NIM Anda',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'NIM tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Field untuk Tahun Lahir
                TextFormField(
                  controller: _tahunLahirController,
                  decoration: const InputDecoration(
                    labelText: 'Tahun Lahir',
                    hintText: 'Masukkan tahun lahir Anda',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  keyboardType: TextInputType.number, // Keyboard khusus angka
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Tahun lahir tidak boleh kosong';
                    }
                    if (int.tryParse(value) == null) {
                      return 'Input harus berupa angka';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // Tombol Kirim
                ElevatedButton(
                  onPressed: _kirimData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Kirim Data'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
