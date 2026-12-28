import 'package:card_game/LogicLayer/game_manager.dart';
import 'package:card_game/Model/card.dart';
import 'package:flutter/material.dart';

class CustomGameCard extends StatefulWidget {
  final CardModel card;
  const CustomGameCard({super.key, required this.card});

  @override
  State<StatefulWidget> createState() {
    return _CustomGameCard();
  }
}

class _CustomGameCard extends State<CustomGameCard> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.card.isDestoryed,
      builder: (context, value, child) {
        return Visibility(
          visible: !value,
          child: GestureDetector(
            onTap: () {
              setState(() {
                if (GameManager.canCardFlip()) {
                  widget.card.flip();
                }
              });
            },
            child: Stack(
              children: [
                Card(
                  color: Colors.blueAccent,
                  child: SizedBox(
                    width: 200,
                    height: 200,
                    child: Icon(widget.card.icon, size: 50),
                  ),
                ),

                ValueListenableBuilder(
                  valueListenable: widget.card.isFlipped(),
                  builder: (context, value, child) {
                    return Visibility(
                      visible: !value,
                      child: Card(
                        color: Colors.orange,
                        child: SizedBox(
                          width: 200,
                          height: 200,
                          child: Icon(Icons.question_mark, size: 70),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
