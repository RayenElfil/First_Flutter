import 'package:flutter/material.dart';
import 'game_model.dart';

class GameDetails extends StatelessWidget {
  final Game game;

  const GameDetails({required this.game, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // La barre bleue en haut avec le nom du jeu
      appBar: AppBar(
        title: Text(game.name),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white, // Texte en blanc
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0), // Marge autour de tout l'écran
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. La grande image
            Container(
              height: 200,
              width: double.infinity, // Prend toute la largeur
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))
                ],
              ),
              child: Image.asset(game.imagePath, fit: BoxFit.cover),
            ),

            const SizedBox(height: 20), // Espace

            // 2. Le texte "Lorem ipsum"
            const Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco.",
              style: TextStyle(fontSize: 16.0, color: Colors.black54),
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 30), // Espace

            // 3. Le prix
            Text(
              "${game.price} TND",
              style: const TextStyle(
                fontSize: 35.0,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const Spacer(), // Pousse le bouton vers le bas (ou ajoute un espace fixe)

            // 4. Le bouton Acheter
            SizedBox(
              width: 200, // Largeur du bouton
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Action du bouton (ex: Ajouter au panier)
                  print("Acheté !");
                },
                icon: const Icon(Icons.shopping_basket),
                label: const Text("Acheter", style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Couleur bleue
                  foregroundColor: Colors.white, // Texte blanc
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5), // Bords légèrement arrondis
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20), // Marge en bas
          ],
        ),
      ),
    );
  }
}