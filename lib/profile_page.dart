import 'package:flutter/material.dart';
import 'library_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres du profil"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            SizedBox(
              height: 150,
              width: double.infinity,
              child: Image.asset("assets/images/minecraft.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 30),

            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mot de passe actuel",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return "Le mot de passe ne doit pas être vide";
                return null;
              },
            ),
            const SizedBox(height: 15),

            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Nouveau mot de passe",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return "Le mot de passe ne doit pas être vide";
                return null;
              },
            ),
            const SizedBox(height: 15),

            TextFormField(
              decoration: const InputDecoration(
                labelText: "Adresse de facturation",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return "L'adresse ne doit pas être vide";
                return null;
              },
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.push(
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
              child: const Text("Enregistrer"),
            ),
          ],
        ),
      ),
    );
  }
}