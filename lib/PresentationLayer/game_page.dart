import 'package:card_game/PresentationLayer/CustomElements/game_grid.dart';
import 'package:flutter/material.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() {
    return _GamePage();
  }
}

class _GamePage extends State<GamePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: GameGrid());
  }
}
