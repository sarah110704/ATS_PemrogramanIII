import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const LogicTrackApp());
}

class LogicTrackApp extends StatelessWidget {
  const LogicTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LogicTrack',
      debugShowCheckedModeBanner: false,
      home: const LoginPage(), // <- panggil halaman login yang baru dibuat
    );
  }
}
