import 'package:flutter/material.dart';
import 'signup_page.dart';
import 'library_page.dart';

class SigninPage extends StatelessWidget {
  const SigninPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("S'authentifier"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          // Image du haut
          SizedBox(
            height: 150,
            width: double.infinity,
            child: Image.asset("assets/images/minecraft.jpg", fit: BoxFit.cover),
          ),

          const SizedBox(height: 40),

          // Champs de texte
          const TextField(
            decoration: InputDecoration(
              labelText: "Username",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          const TextField(
            obscureText: true, // Mot de passe caché
            decoration: InputDecoration(
              labelText: "Mot de passe",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 40),

          // Bouton SignIn
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LibraryPage()),
              );
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            ),
            child: const Text("S'authentifier", style: TextStyle(fontSize: 18)),
          ),

          const SizedBox(height: 15),

          // Bouton SignUp
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SignupPage()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            ),
            child: const Text("Créer un compte", style: TextStyle(fontSize: 18)),
          ),

          const SizedBox(height: 20),

          // Lien mot de passe oublié
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Mot de passe oublié ? "),
              GestureDetector(
                onTap: () { print("Mot de passe oublié cliqué"); },
                child: const Text(
                  "Cliquez ici",
                  style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}