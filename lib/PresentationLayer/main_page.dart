import 'package:card_game/LogicLayer/card_manager.dart';
import 'package:card_game/LogicLayer/game_manager.dart';
import 'package:card_game/PresentationLayer/CustomElements/difficulty_picker.dart';
import 'package:card_game/PresentationLayer/game_page.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  DifficultyPicker difficultyPicker = DifficultyPicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 61, 22, 192),
        title: Center(
          child: Text(
            "Pick Game Difficulty",
            style: TextStyle(
              fontSize: 36,
              fontWeight: .w400,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              difficultyPicker,
              SizedBox(height: 100),
              SizedBox(
                height: 100,
                width: 300,
                child: ElevatedButton(
                  onPressed: () {
                    GameManager.resetCards();
                    GameManager.resetMoves();
                    CardManager.makeCards(
                      DifficultyLevels.values[difficultyPicker.activeIndex],
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => GamePage(
                          difficultyLevel: DifficultyLevels
                              .values[difficultyPicker.activeIndex],
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 61, 22, 192),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: const Color.fromARGB(60, 0, 0, 0),
                      ),
                    ),
                  ),
                  child: Text(
                    "Start Game",
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
