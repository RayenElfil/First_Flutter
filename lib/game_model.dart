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

  Game(
    name: "Resident Evil VIII",
    price: 200,
    imagePath: "assets/images/re8.jpg",
  ),

  Game(
    name: "Need For Speed Heat",
    price: 100,
    imagePath: "assets/images/nfs.jpg",
  ),

  Game(
    name: "Red Dead Redemption II",
    price: 150,
    imagePath: "assets/images/rdr2.jpg",
  ),

  Game(
    name: "FIFA 22",
    price: 100,
    imagePath: "assets/images/fifa.jpg",
  ),

];