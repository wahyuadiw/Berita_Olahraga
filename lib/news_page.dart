import 'package:flutter/material.dart';
import 'news_detail_page1.dart';
import 'news_detail_page2.dart';
import 'news_detail_page3.dart';


class NewsPage extends StatelessWidget {
  // --- DATA BERITA ---
  final List<Map<String, dynamic>> newsData = [
    {
      "title": "Timnas Indonesia Menang Besar di Laga Uji Coba",
      "author": "Wahyu Adi",
      "comments": 5,
      "labels": ["SEPAK BOLA", "NASIONAL"],
      "image": "assets/g1.jpg"
    },
    {
      "title": "Pebulutangkis Indonesia Raih Emas di Kejuaraan Dunia",
      "author": "Andi Pratama",
      "comments": 3,
      "labels": ["BADMINTON", "DUNIA"],
      "image": "assets/g2.jpg"
    },
    {
      "title": "Atlet Lari Putri Pecahkan Rekor Nasional",
      "author": "Sarah Wijaya",
      "comments": 1,
      "labels": ["ATLETIK", "REKOR"],
      "image": "assets/g3.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- APPBAR ---
      appBar: AppBar(
        title: const Text("Explore"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(child: Text("Filter")),
          )
        ],
      ),

      // --- LIST BERITA ---
      body: ListView.builder(
        itemCount: newsData.length,
        itemBuilder: (context, index) {
          final item = newsData[index];

          return Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 2),
            color: Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- GAMBAR BERITA ---
                Container(
                  width: 90,
                  height: 90,
                  color: Colors.grey[300],
                  child: Image.asset(
                    item["image"],
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(width: 12),

                // --- ISI BERITA ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // --- JUDUL BISA DIKLIK ---
                      GestureDetector(
                        onTap: () {
                          if (index == 0) {
                            Navigator.push(context,
                              MaterialPageRoute(builder: (context) => NewsDetailPage1()),
                            );
                          } else if (index == 1) {
                            Navigator.push(context,
                              MaterialPageRoute(builder: (context) => NewsDetailPage2()),
                            );
                          } else {
                            Navigator.push(context,
                              MaterialPageRoute(builder: (context) => NewsDetailPage3()),
                            );
                          }
                        },
                        child: Text(
                          item["title"],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),

                      const SizedBox(height: 4),

                      // --- PENULIS ---
                      Text(
                        "by ${item['author']}",
                        style: const TextStyle(color: Colors.black54),
                      ),

                      const SizedBox(height: 8),

                      // --- LABEL BERITA ---
                      Wrap(
                        spacing: 6,
                        children: item["labels"]
                            .map<Widget>(
                              (label) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(label),
                          ),
                        )
                            .toList(),
                      ),

                      const SizedBox(height: 8),

                      // --- KOMENTAR ---
                      Row(
                        children: [
                          const Icon(Icons.comment,
                              size: 16, color: Colors.black54),
                          const SizedBox(width: 5),
                          Text(
                            "${item['comments']} Comments",
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

      // --- BOTTOM NAVIGATION ---
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.circle_outlined), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ""),
        ],
      ),
    );
  }
}
