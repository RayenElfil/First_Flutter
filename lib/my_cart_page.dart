import 'package:flutter/material.dart';
import 'game_model.dart';

class MyCartPage extends StatelessWidget {
  const MyCartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartItems = gameList.take(3).toList();

    int total = 0;
    for (var game in cartItems) {
      total += game.price;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Panier"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                "Total : $total TND",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const Divider(),

          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final game = cartItems[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.delete_forever, size: 30),
                        onPressed: () {},
                      ),

                      const SizedBox(width: 10),

                      SizedBox(
                        width: 120,
                        height: 70,
                        child: Image.asset(game.imagePath, fit: BoxFit.cover),
                      ),

                      const Spacer(),

                      Text(
                        "${game.price} TND",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}