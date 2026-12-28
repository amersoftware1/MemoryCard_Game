import 'package:card_game/PresentationLayer/CustomElements/custom_game_card.dart';
import 'package:flutter/material.dart';
import '../../LogicLayer/card_manager.dart';

class GameGrid extends StatefulWidget {
  const GameGrid({super.key});

  @override
  State<GameGrid> createState() {
    return _GameGrid();
  }
}

class _GameGrid extends State<GameGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // Number of columns

        crossAxisSpacing: 0, // Horizontal spacing
      ),

      itemCount: CardManager.cards.value.length,
      itemBuilder: (context, index) {
        return CustomGameCard(card: CardManager.cards.value[index]);
      },
    );
  }
}
