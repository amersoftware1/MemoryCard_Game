import 'dart:io';

import 'package:card_game/Model/card.dart';

import 'card_manager.dart';
import 'package:flutter/material.dart';

class GameManager {
  static ValueNotifier<int> numberOfMoves = ValueNotifier<int>(0);
  static ValueNotifier<int> numberOfFlippedCards = ValueNotifier<int>(0);

  static bool canCardFlip() {
    if (numberOfFlippedCards.value == 2) {
      return false;
    }

    return true;
  }

  static void notifyCardFliped() async {
    numberOfMoves.value++;
    numberOfFlippedCards.value++;
    if (numberOfFlippedCards.value == 2) {
      await Future.delayed(Duration(seconds: 1));
      checkForMatch();
    }
  }

  static void resetMoves() {
    numberOfMoves.value = 0;
  }

  static void resetCards() {
    numberOfFlippedCards.value = 0;
    CardManager.resetCards();
  }

  static void checkForMatch() {
    final flippedCards = CardManager.getCards()
        .where((card) => card.isFlipped().value)
        .toList();

    if (flippedCards.length != 2) return;

    if (flippedCards[0].icon == flippedCards[1].icon) {
      flippedCards[0].destroy();
      flippedCards[1].destroy();
    }

    resetCards();
  }
}
