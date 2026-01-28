import 'package:flutter/material.dart';

class NewsDetailPage3 extends StatelessWidget {
  const NewsDetailPage3({super.key});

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
                  "assets/g3.jpg",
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
                    "Atlet Lari Putri Pecahkan Rekor Nasional",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "by Sarah Wijaya",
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
                    "Sejarah baru tercipta di dunia atletik Indonesia ketika atlet lari putri berhasil "
                        "memecahkan rekor nasional lomba 400 meter. Catatan waktunya 0.7 detik lebih cepat "
                        "dari rekor sebelumnya yang telah bertahan selama 12 tahun.\n\n"
                        "Dengan teknik berlari yang efisien dan stamina luar biasa, ia mampu menjaga "
                        "kecepatan sejak start hingga garis finis. Pelatihnya mengatakan bahwa "
                        "pencapaian ini merupakan hasil latihan intensif selama beberapa bulan terakhir.\n\n"
                        "Prestasi ini diharapkan menjadi awal kebangkitan atletik Indonesia di kancah internasional.",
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
