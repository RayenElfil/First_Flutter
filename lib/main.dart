import 'package:flutter/material.dart';
import 'game_model.dart';
import 'game_card.dart';
import 'signup_page.dart';

void main() {
  runApp(const GStoreApp());
}

class GStoreApp extends StatelessWidget {
  const GStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'G-Store ESPRIT',
      home: const SignupPage()
      /*Scaffold(
        appBar: AppBar(
          title: const Text('G-Store ESPRIT'),
          backgroundColor: Colors.blue, // Couleur de barre
        ),
        body: ListView.builder(
          itemCount: gameList.length,
          itemBuilder: (context, index) {
            return GameCard(game: gameList[index]);
          },
        ),
      ), */
    );
  }
}