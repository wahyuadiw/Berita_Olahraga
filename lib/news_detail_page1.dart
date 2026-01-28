import 'package:flutter/material.dart';

class NewsDetailPage1 extends StatelessWidget {
  const NewsDetailPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // GAMBAR + TOMBOL BACK
            Stack(
              children: [
                // GAMBAR BESAR
                Image.asset(
                  "assets/g1.jpg",
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),

                // TOMBOL BACK DI POJOK KANAN ATAS
                Positioned(
                  top: 40,
                  right: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // DOT INDICATOR
            const Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.circle, size: 8, color: Colors.black87),
                  SizedBox(width: 6),
                  Icon(Icons.circle, size: 8, color: Colors.black38),
                  SizedBox(width: 6),
                  Icon(Icons.circle, size: 8, color: Colors.black38),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // JUDUL
                  const Text(
                    "Timnas Indonesia Menang Besar di Laga Uji Coba",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // PENULIS
                  const Text(
                    "by Wahyu Adi",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),

                  const SizedBox(height: 18),

                  // LIKE & COMMENT
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.thumb_up_alt_outlined),
                        label: const Text("Like"),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.comment_outlined),
                        label: const Text("Comment"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ISI BERITA
                  const Text(
                    "Timnas Indonesia tampil luar biasa dalam laga uji coba menghadapi Tim Asia Tenggara. "
                        "Sejak awal pertandingan, Indonesia berhasil menguasai jalannya permainan dengan pressing tinggi "
                        "dan serangan cepat melalui kedua sayap.\n\n"
                        "Gol pertama dicetak pada menit ke-14 lewat sundulan penyerang muda yang sedang naik daun. "
                        "Sementara itu, gol kedua hadir melalui tendangan jarak jauh yang spektakuler. "
                        "Pertandingan ditutup dengan skor 4–1, memberikan kepercayaan diri tinggi sebelum turnamen resmi dimulai.\n\n"
                        "Pelatih menyatakan bahwa performa ini merupakan hasil kerja keras dan disiplin pemain selama latihan.",
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
