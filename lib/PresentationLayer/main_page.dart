import 'package:card_game/LogicLayer/card_manager.dart';
import 'package:card_game/LogicLayer/game_manager.dart';
import 'package:card_game/PresentationLayer/game_page.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 220, 217, 217),

      body: Center(
        child: Column(
          children: [
            Text("Select Difficulty", style: TextStyle(fontSize: 50)),
            SizedBox(height: 50),
            CustomCard(
              text: 'Hard',
              isActive: activeIndex == 0,
              onTap: () {
                setState(() {
                  activeIndex = 0;
                });
              },
            ),

            CustomCard(
              text: 'Meduim',
              isActive: activeIndex == 1,
              onTap: () {
                setState(() {
                  activeIndex = 1;
                });
              },
            ),

            CustomCard(
              text: 'Easy',
              isActive: activeIndex == 2,
              onTap: () {
                setState(() {
                  activeIndex = 2;
                });
              },
            ),
            SizedBox(height: 100),
            SizedBox(
              height: 100,
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  GameManager.resetCards();
                  GameManager.resetMoves();
                  CardManager.makeCards();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GamePage(
                        difficultyLevel: DifficultyLevels.values[activeIndex],
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text("Start", style: TextStyle(fontSize: 30)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;

  const CustomCard({
    super.key,
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 119,
        width: 342,
        child: Card(
          color: isActive
              ? const Color.fromARGB(255, 61, 22, 192)
              : const Color.fromARGB(255, 235, 234, 227),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 36,
                color: isActive ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
