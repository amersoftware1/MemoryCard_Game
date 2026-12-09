import 'package:flutter/material.dart';
import '../../LogicLayer/card_manager.dart';
import 'game_card.dart';

class GameGrid extends StatelessWidget {
  const GameGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      children: [
        Row(
          spacing: 10.0,
          mainAxisAlignment: .center,
          children: [
            ...List.generate(
              4,
              (index) => GameCard(card: CardManager.getCards()[index]),
            ),
          ],
        ),
        SizedBox(height: 10.0),
        Row(
          spacing: 10.0,
          mainAxisAlignment: .center,
          children: [
            ...List.generate(
              4,
              (index) => GameCard(card: CardManager.getCards()[index]),
            ),
          ],
        ),
      ],
    );
  }
}
