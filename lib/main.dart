import 'package:flutter/material.dart';
import 'signin_page.dart';

void main() {
  runApp(const GStoreApp());
}

class GStoreApp extends StatelessWidget {
  const GStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'G-Store ESPRIT',

      home: SigninPage(),
    );
  }
}