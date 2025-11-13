import 'package:flutter/material.dart';
import 'game_model.dart';

class GameCard extends StatelessWidget {
  final Game game;

  const GameCard({required this.game, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),

          // 1. Image à Gauche (Leading)
          leading: Container(
            width: 70,
            height: 100,
            //
            // Le chemin d'accès "assets/..." nécessite de configurer les assets (voir Étape 2.4)
            child: Image.asset(game.imagePath, fit: BoxFit.cover),
          ),

          // 2. Titre et Prix (Title)
          title: Text(
            game.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
          ),
          subtitle: Text(
            "${game.price} TND",
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),

          // 3. Flèche ou autre à Droite (Trailing) - Non nécessaire pour l'instant
          // trailing: const Icon(Icons.keyboard_arrow_right, color: Colors.grey, size: 30.0),
        ),
      ),
    );
  }
}