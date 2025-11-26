import 'package:flutter/material.dart';
import 'game_model.dart';

class GameDetails extends StatefulWidget {
  final Game game;

  const GameDetails({required this.game, super.key});

  @override
  State<GameDetails> createState() => _GameDetailsState();
}

class _GameDetailsState extends State<GameDetails> {
  // La variable d'état (State)
  int stock = 3000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.game.name),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image
            Container(
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))
                ],
              ),
              child: Image.asset(widget.game.imagePath, fit: BoxFit.cover),
            ),

            const SizedBox(height: 20),

            // Description
            const Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              style: TextStyle(fontSize: 16.0, color: Colors.black54),
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 30),

            // Prix
            Text(
              "${widget.game.price} TND",
              style: const TextStyle(
                fontSize: 35.0,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            // Affichage du Stock
            Text(
              "Exemplaires disponibles : $stock",
              style: const TextStyle(
                  fontSize: 14.0,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold
              ),
            ),

            const Spacer(),

            // Bouton Acheter
            SizedBox(
              width: 200,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    if (stock > 0) stock--;
                  });
                },
                icon: const Icon(Icons.shopping_basket),
                label: const Text("Acheter", style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}