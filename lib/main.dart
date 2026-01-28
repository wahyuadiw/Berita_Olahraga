import 'package:flutter/material.dart';
import 'login_page.dart';   // <-- buat memanggil login

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,   // menghilangkan banner debug
      home: LoginPage(),                   // <-- halaman pertama yang muncul
    );
  }
}
