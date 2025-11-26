import 'package:flutter/material.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // La barre bleue en haut
      appBar: AppBar(
        title: const Text("Inscription"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // ListView permet de scroller si le clavier cache les champs
      body: ListView(
        padding: const EdgeInsets.all(20.0), // Marge tout autour
        children: [
          // 1. L'image du haut
          SizedBox(
            height: 150,
            width: double.infinity,
            child: Image.asset(
              "assets/images/minecraft.jpg", // Vérifie que c'est le bon nom dans ton dossier assets
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 30), // Espace sous l'image

          // 2. Les champs de texte (J'ai créé une fonction en bas pour éviter de répéter le code)
          _buildTextField("Username"),
          const SizedBox(height: 15),
          _buildTextField("Email"),
          const SizedBox(height: 15),
          _buildTextField("Mot de passe", isPassword: true),
          const SizedBox(height: 15),
          _buildTextField("Année de naissance", isNumber: true),
          const SizedBox(height: 15),
          _buildTextField("Adresse de facturation"),

          const SizedBox(height: 30), // Espace avant les boutons

          // 3. Les deux boutons côte à côte
          Row(
            mainAxisAlignment: MainAxisAlignment.center, // Centrés
            children: [
              ElevatedButton(
                onPressed: () {
                  // Action S'inscrire
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                ),
                child: const Text("S'inscrire"),
              ),

              const SizedBox(width: 20), // Espace entre les boutons

              ElevatedButton(
                onPressed: () {
                  // Action Annuler (Retour en arrière)
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                ),
                child: const Text("Annuler"),
              ),
            ],
          )
        ],
      ),
    );
  }

  // Fonction pour fabriquer un champ de texte stylisé rapidement
  Widget _buildTextField(String label, {bool isPassword = false, bool isNumber = false}) {
    return TextField(
      obscureText: isPassword, // Cache le texte si c'est un mot de passe
      keyboardType: isNumber ? TextInputType.number : TextInputType.text, // Clavier numérique pour l'année
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(), // Le cadre rectangulaire
      ),
    );
  }
}