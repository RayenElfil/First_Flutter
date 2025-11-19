import 'package:flutter/material.dart';
import 'game_model.dart';
import 'game_details.dart';

class GameCard extends StatelessWidget {
  final Game game;

  const GameCard({required this.game, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),

      child: InkWell( // <--- AJOUT : Rend la carte cliquable
        onTap: () {
          // Navigation vers la page de détails
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GameDetails(game: game),
            ),
          );
        },

        child: Container(
          decoration: const BoxDecoration(color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.all(8.0), // Un peu d'espace autour de tout
            child: Row(

              children: [
                // 1. Image à Gauche (Leading)
                SizedBox(
                  width: 150, // On force une largeur plus grande (environ 40% de l'écran)
                  height: 100, // Hauteur fixe pour uniformiser les cartes
                  child: Image.asset(
                    game.imagePath,
                    fit: BoxFit.cover, // L'image remplit tout l'espace sans se déformer
                  ),
                ),

                const SizedBox(width: 15),
                // 2. Titre et Prix (Title)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Aligner à gauche
                    children: [
                      // Nom du jeu
                      Text(
                        game.name,
                        style: const TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.normal, // Police normale comme sur la photo
                        ),
                      ),

                      const SizedBox(height: 5), // Espace vertical
                      // Prix en gros
                      Text(
                        "${game.price} TND",
                        style: const TextStyle(
                          fontSize: 26.0, // Taille beaucoup plus grande
                          fontWeight: FontWeight.bold, // En gras
                          color: Colors.black, // Noir (pas rouge comme avant)
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}