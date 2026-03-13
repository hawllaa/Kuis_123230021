import 'package:flutter/material.dart';

class aboutPage extends StatelessWidget {
  final String username;
  const aboutPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF2D8), 
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF4E342E)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "About",
          style: TextStyle(
            color: Color(0xFF4E342E),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 30), 
            Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/cs.jpeg'),
                      fit: BoxFit.cover,
                    ),
                  ), 
            ),
            const SizedBox(height: 20),

            Text(
              "Halaman About\n\nPertanyaan Umum (FAQ)\nTemukan jawaban atas berbagai pertanyaan yang sering ditanyakan oleh pengguna mengenai penggunaan aplikasi ini.\nDari proses pendaftaran, cara membeli barang, hingga pengaturan akun,\nsemua jawaban ada di sini untuk mempermudah pengalaman Anda.\n\nPanduan Penggunaan\nPelajari langkah demi langkah cara menggunakan fitur-fitur aplikasi kami.\nPanduan ini akan membantu Anda memahami bagaimana memaksimalkan penggunaan aplikasi,\nmulai dari mencari produk hingga menyelesaikan transaksi dengan mudah.\n\nKontak Dukungan\nJika Anda membutuhkan bantuan lebih lanjut, tim dukungan kami siap membantu.\nAnda dapat menghubungi kami melalui email, telepon, atau live chat.\nKami berkomitmen untuk memberikan solusi terbaik bagi setiap masalah atau pertanyaan yang Anda miliki.",
              style: TextStyle(
                fontSize: 15,
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}