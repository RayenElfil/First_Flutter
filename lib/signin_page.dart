import 'package:flutter/material.dart';
import 'signup_page.dart';
import 'library_page.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  // 1. La clé du formulaire
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // (Optionnel) Contrôleurs si tu veux récupérer le texte plus tard
  final TextEditingController _usernameCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("S'authentifier"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // 2. On enveloppe le tout dans un Widget Form
      body: Form(
        key: _formKey, // On attache la clé ici
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            SizedBox(
              height: 150,
              width: double.infinity,
              child: Image.asset("assets/images/minecraft.jpg", fit: BoxFit.cover),
            ),

            const SizedBox(height: 40),

            // Champ Username avec validation
            TextFormField(
              controller: _usernameCtrl,
              decoration: const InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
              // Le validateur :
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Le username ne doit pas être vide";
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            // Champ Mot de passe avec validation
            TextFormField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mot de passe",
                border: OutlineInputBorder(),
              ),
              // Le validateur :
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Le mot de passe ne doit pas être vide";
                }
                return null;
              },
            ),

            const SizedBox(height: 40),

            // Bouton S'authentifier
            ElevatedButton(
              onPressed: () {
                // 3. On vérifie si le formulaire est valide avant de passer
                if (_formKey.currentState!.validate()) {
                  // Si c'est bon, on change de page
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LibraryPage()),
                  );
                }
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

            // Bouton Créer un compte (Pas de validation nécessaire ici)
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

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Mot de passe oublié ? "),
                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "Cliquez ici",
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}