import 'package:card_game/PresentationLayer/CustomElements/custom_game_card.dart';
import 'package:flutter/material.dart';
import '../../LogicLayer/card_manager.dart';
import 'game_card.dart';

class GameGrid extends StatelessWidget {
  const GameGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Wrap(
            children: [
              ...List.generate(
                CardManager.getCards().length,
                (index) => CustomGameCard(card: CardManager.getCards()[index]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
