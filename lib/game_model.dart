class Game {
  final String name;
  final int price;
  final String imagePath;

  const Game({
    required this.name,
    required this.price,
    required this.imagePath,
  });
}

const List<Game> gameList = [
  Game(
    name: "Devil May Cry 5",
    price: 200,
    imagePath: "assets/images/dmc5.jpg",
  ),
  // 2. Resident Evil VIII
  Game(
    name: "Resident Evil VIII",
    price: 200,
    imagePath: "assets/images/re8.jpg",
  ),

  // 3. Need For Speed Heat
  Game(
    name: "Need For Speed Heat",
    price: 100,
    imagePath: "assets/images/nfs.jpg",
  ),

  // 4. Red Dead Redemption II
  Game(
    name: "Red Dead Redemption II",
    price: 150,
    imagePath: "assets/images/rdr2.jpg",
  ),

  // 5. FIFA 22 (J'utilise l'image 'fifa' que vous avez nommée)
  Game(
    name: "FIFA 22",
    price: 100,
    imagePath: "assets/images/fifa.jpg",
  ),

  // (Optionnel : Ajout de Minecraft que vous aviez aussi)
  // Game(
  //   name: "Minecraft Dungeons",
  //   price: 50,
  //   imagePath: "assets/images/minecraft.jpg",
  // ),
];