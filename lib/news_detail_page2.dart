import 'package:flutter/material.dart';

class NewsDetailPage2 extends StatelessWidget {
  const NewsDetailPage2({super.key});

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
                Image.asset(
                  "assets/g2.jpg",
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  top: 40,
                  right: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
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

                  const Text(
                    "Pebulutangkis Indonesia Raih Emas di Kejuaraan Dunia",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "by Andi Pratama",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),

                  const SizedBox(height: 18),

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

                  const Text(
                    "Prestasi luar biasa kembali ditorehkan oleh atlet bulutangkis Indonesia. "
                        "Dalam final Kejuaraan Dunia, atlet tunggal putra berhasil menumbangkan "
                        "unggulan pertama dengan permainan cepat dan kontrol akurasi pukulan.\n\n"
                        "Pertandingan berlangsung ketat sejak awal, namun mental juara membuat "
                        "atlet Indonesia mampu bangkit pada set penentuan dan menutup laga dengan "
                        "kemenangan dramatis 21–18.\n\n"
                        "Kemenangan ini memperkuat posisi Indonesia sebagai salah satu kekuatan utama bulutangkis dunia.",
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
