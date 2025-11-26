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
      debugShowCheckedModeBanner: false,
      title: 'G-Store ESPRIT',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('G-Store ESPRIT'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SignupPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: gameList.length,
        itemBuilder: (context, index) {
          return GameCard(game: gameList[index]);
        },
      ),
    );
  }
}