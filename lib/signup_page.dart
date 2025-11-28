import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // 1. La Clé globale qui permet de valider le formulaire
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // 2. Les Contrôleurs pour récupérer le texte saisi
  final TextEditingController _usernameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _yearCtrl = TextEditingController();
  final TextEditingController _addressCtrl = TextEditingController();

  // Fonction pour nettoyer les contrôleurs quand la page est fermée (Bonne pratique)
  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _yearCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inscription"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Form( // <--- Le Widget FORM englobe tout
        key: _formKey, // On lie la clé ici
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            SizedBox(
              height: 150,
              width: double.infinity,
              child: Image.asset("assets/images/minecraft.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 30),

            // --- CHAMPS DE TEXTE AVEC VALIDATION ---

            // Username
            TextFormField(
              controller: _usernameCtrl,
              decoration: const InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Le username ne doit pas être vide";
                }
                if (value.length < 5) {
                  return "Le username doit avoir au moins 5 caractères";
                }
                return null; // Null signifie "Pas d'erreur"
              },
            ),
            const SizedBox(height: 15),

            // Email
            TextFormField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "L'adresse email ne doit pas être vide";
                }
                if (!value.contains("@")) {
                  return "Ce n'est pas un email valide";
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            // Mot de passe
            TextFormField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mot de passe",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Le mot de passe ne doit pas être vide";
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            // Année de naissance
            TextFormField(
              controller: _yearCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Année de naissance",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "L'année de naissance ne doit pas être vide";
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            // Adresse
            TextFormField(
              controller: _addressCtrl,
              decoration: const InputDecoration(
                labelText: "Adresse de facturation",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "L'adresse ne doit pas être vide";
                }
                return null;
              },
            ),

            const SizedBox(height: 30),

            // --- BOUTONS ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // 3. ON DÉCLENCHE LA VALIDATION ICI
                    if (_formKey.currentState!.validate()) {
                      // Si tout est valide, on affiche le popup (Slide 13)
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Informations"),
                            content: Text(
                              "Username: ${_usernameCtrl.text}\n"
                                  "Email: ${_emailCtrl.text}\n"
                                  "Année: ${_yearCtrl.text}\n"
                                  "Adresse: ${_addressCtrl.text}",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Fermer"),
                              )
                            ],
                          );
                        },
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                  child: const Text("S'inscrire"),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Retour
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
      ),
    );
  }
}