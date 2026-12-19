import 'package:card_game/LogicLayer/game_manager.dart';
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
    return Scaffold(
      body: GameGrid(),

      //TODO delete the ButtomNavigatoinBar later
      bottomNavigationBar: NavigationBar(
        destinations: [
          TextButton(
            onPressed: () {
              GameManager.resetCards();
              setState(() {});
            },
            child: Text("Reset Card"),
          ),
          Text(""),
        ],
      ),
    );
  }
}
