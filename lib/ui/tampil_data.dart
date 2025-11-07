import 'package:flutter/material.dart';

class TampilDataView extends StatelessWidget {
  // Deklarasikan variabel untuk menampung data yang dikirim
  final String nama;
  final String nim;
  final String tahunLahir;

  // Buat constructor untuk menerima data
  const TampilDataView({
    super.key,
    required this.nama,
    required this.nim,
    required this.tahunLahir,
  });

  @override
  Widget build(BuildContext context) {
    // Hitung umur (opsional, tapi membuat lebih menarik)
    int umur =
        DateTime.now().year - (int.tryParse(tahunLahir) ?? DateTime.now().year);

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Data Input')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Agar Card pas dengan konten
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Icon(
                      Icons.check_circle_outline,
                      color: Colors.green,
                      size: 70,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Center(
                    child: Text(
                      'Data Berhasil Disimpan',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),

                  // Menampilkan data
                  _buildDataRow(Icons.person_outline, 'Nama', nama),
                  _buildDataRow(Icons.badge_outlined, 'NIM', nim),
                  _buildDataRow(Icons.cake_outlined, 'Tahun Lahir', tahunLahir),
                  _buildDataRow(
                    Icons.hourglass_bottom,
                    'Perkiraan Umur',
                    '$umur tahun',
                  ),

                  const SizedBox(height: 24),
                  Center(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context); // Kembali ke halaman form
                      },
                      child: const Text('Kembali'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget helper untuk membuat baris data (biar rapi)
  Widget _buildDataRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
