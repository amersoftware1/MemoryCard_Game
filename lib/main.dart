import 'package:card_game/Model/card.dart';
import 'package:card_game/PresentationLayer/CustomElements/custom_game_card.dart';
import 'package:card_game/PresentationLayer/game_page.dart';
import 'package:flutter/material.dart';
import 'PresentationLayer/tutorial_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: GamePage()),
    );
  }
}
