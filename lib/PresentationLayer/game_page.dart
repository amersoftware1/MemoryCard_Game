import 'package:card_game/LogicLayer/game_manager.dart';
import 'package:card_game/PresentationLayer/CustomElements/game_grid.dart';

import 'package:card_game/PresentationLayer/CustomElements/timer_widget.dart';
import 'package:flutter/material.dart';

enum DifficultyLevels { hard, meduim, easy }

class GamePage extends StatefulWidget {
  final DifficultyLevels difficultyLevel;
  const GamePage({super.key, required this.difficultyLevel});

  @override
  State<GamePage> createState() {
    return _GamePage();
  }
}

class _GamePage extends State<GamePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: Center(
          child: Text(
            widget.difficultyLevel.name,
            style: TextStyle(
              fontSize: 50,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
            textAlign: .start,
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 40, right: 40),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .start,
                  children: [
                    Text(
                      widget.difficultyLevel.name,
                      style: TextStyle(fontSize: 36),
                    ),
                  ],
                ),
                FittedBox(
                  child: Row(
                    children: [
                      Card(
                        child: SizedBox(
                          height: 100,
                          width: 200,
                          child: ListTile(
                            title: Text("Timer"),
                            subtitle: TimerWidget(),
                            leading: Icon(Icons.timer),
                          ),
                        ),
                      ),
                      Card(
                        child: SizedBox(
                          height: 100,
                          width: 200,
                          child: ListTile(
                            title: Text("Moves"),
                            subtitle: ValueListenableBuilder(
                              valueListenable: GameManager.numberOfMoves,
                              builder: (_, value, _) {
                                return Text(
                                  "$value",
                                  style: TextStyle(fontSize: 30),
                                );
                              },
                            ),
                            leading: Icon(Icons.compare_arrows_rounded),
                          ),
                        ),
                      ),
                      Card(
                        child: SizedBox(
                          height: 100,
                          width: 200,
                          child: ListTile(
                            title: Text("Flipped Cards"),
                            subtitle: ValueListenableBuilder(
                              valueListenable: GameManager.numberOfFlippedCards,
                              builder: (_, value, _) {
                                return Text(
                                  "$value",
                                  style: TextStyle(fontSize: 30),
                                );
                              },
                            ),
                            leading: Icon(Icons.copy_all_rounded),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          GameGrid(),
        ],
      ),
    );
  }
}
