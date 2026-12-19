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
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          ValueListenableBuilder(
            valueListenable: CardManager.cards,
            builder: (context, value, child) {
              return Wrap(
                children: [
                  ...List.generate(
                    value.length,
                    (index) => CustomGameCard(card: value[index]),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
