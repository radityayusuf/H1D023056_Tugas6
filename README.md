Proyek Flutter: NIM_Tugas6 (H1D023056_Tugas6)
Nama : Raditya Yusuf Ramadhan
NIM : H1D023056
SHIFT : B

Tampilan : 
<img width="1080" height="2400" alt="Screenshot_1762519214" src="https://github.com/user-attachments/assets/cd21b428-967f-4917-bb1f-e8ba29ce53d3" />

<img width="1080" height="2400" alt="Screenshot_1762519227" src="https://github.com/user-attachments/assets/9d869b47-4c0b-40ab-beb0-138fd4d951f0" />


Alur Aplikasi
1. Halaman Form (`form_data.dart`): Pengguna menginput Nama, NIM, dan Tahun Lahir melalui `TextFormField`.
2.  Validasi: Form akan memvalidasi input agar tidak ada data yang kosong sebelum dikirim.
3.  Navigasi & Pengiriman Data: Saat tombol "Kirim Data" ditekan, aplikasi akan berpindah (navigasi) ke halaman Halaman Tampil Data (`tampil_data.dart`).
4.  Halaman Tampil Data (`tampil_data.dart`): Halaman ini menerima data yang dikirim dari halaman form dan menampilkannya kepada pengguna.

Penjelasan Proses Passing Data

Proses passing data dari form (halaman `FormDataView`) ke halaman tampilan (halaman `TampilDataView`) dilakukan menggunakan Constructor Parameter.

Berikut adalah langkah-langkah detailnya:

1. Pengumpulan Data (di `form_data.dart`)

 Data dari setiap `TextFormField` (Nama, NIM, Tahun Lahir) dikelola menggunakan `TextEditingController`.
 Saat tombol "Kirim Data" (`ElevatedButton`) ditekan, fungsi `_kirimData()` dipanggil.
 Di dalam `_kirimData()`, kita mengambil nilai teks dari setiap controller.
    ```dart
    String nama = _namaController.text;
    String nim = _nimController.text;
    String tahunLahir = _tahunLahirController.text;
    ```

2. Pengiriman Data (di `form_data.dart`)

 Data tersebut dikirimkan ke halaman `TampilDataView` ketika kita melakukan navigasi menggunakan `Navigator.push`.
 Kita memasukkan variabel data (nama, nim, tahunLahir) ke dalam constructor dari widget `TampilDataView`.
    ```dart
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TampilDataView(
          // Data dilempar sebagai parameter constructor
          nama: nama,
          nim: nim,
          tahunLahir: tahunLahir,
        ),
      ),
    );
    ```

3. Penerimaan Data (di `tampil_data.dart`)

 Di dalam file `tampil_data.dart`, kelas `TampilDataView` (sebuah `StatelessWidget`) disiapkan untuk menerima data.
 Kita mendeklarasikan variabel `final` di dalam kelas untuk menampung data yang akan diterima.
    ```dart
    class TampilDataView extends StatelessWidget {
      // 1. Deklarasi variabel untuk menampung data
      final String nama;
      final String nim;
      final String tahunLahir;
    ```
 Kita membuat constructor untuk kelas `TampilDataView` yang mewajibkan (`required`) parameter-parameter ini diisi saat kelas dipanggil.
    ```dart
      // 2. Membuat constructor untuk menerima data
      const TampilDataView({
        super.key,
        required this.nama,
        required this.nim,
        required this.tahunLahir,
      });
    ```

4. Penggunaan Data (di `tampil_data.dart`)

 Setelah data diterima dan disimpan dalam variabel kelas (seperti `this.nama`), data tersebut siap digunakan di dalam method `build` untuk ditampilkan ke layar, misalnya di dalam `Text` widget.
    ```dart
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        ...
        // 3. Data digunakan di dalam widget
        Text('Nama: $nama'),
        Text('NIM: $nim'),
        Text('Tahun Lahir: $tahunLahir'),
        ...
      );
    }
    ```



