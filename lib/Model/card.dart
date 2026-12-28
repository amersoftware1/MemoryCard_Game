import 'package:card_game/LogicLayer/card_manager.dart';
import 'package:card_game/LogicLayer/game_manager.dart';
import 'package:flutter/material.dart';

class CardModel {
  final IconData icon;
  final ValueNotifier<bool> _isFlipped = ValueNotifier<bool>(false);
  final ValueNotifier<bool> isDestoryed = ValueNotifier<bool>(false);

  CardModel({required this.icon});

  ValueNotifier<bool> isFlipped() {
    return _isFlipped;
  }

  void flip() {
    if (!_isFlipped.value) {
      _isFlipped.value = !_isFlipped.value;
      GameManager.notifyCardFliped();
    }
  }

  void reset() {
    _isFlipped.value = false;
  }

  void destroy() {
    isDestoryed.value = true;
  }
}
