import 'dart:math';
import 'package:card_game/PresentationLayer/game_page.dart'
    show DifficultyLevels;

import '../Model/card.dart';
import 'package:flutter/material.dart';

class CardManager {
  //static final List<CardModel> _cards = [];
  static ValueNotifier<List<CardModel>> cards = ValueNotifier<List<CardModel>>(
    [],
  );

  static List<IconData> cardIconList = [
    Icons.home,
    Icons.abc,
    Icons.ac_unit,
    Icons.access_alarm_sharp,
    Icons.zoom_in_outlined,
    Icons.macro_off,
    Icons.account_balance,
    Icons.account_circle_sharp,

    Icons.flight,
    Icons.pets,
    Icons.music_note,
    Icons.sports_basketball,
    Icons.lightbulb,
    Icons.camera_alt,
    Icons.directions_boat,
    Icons.rocket_launch,
    Icons.forest,
    Icons.restaurant,
    Icons.fingerprint,
    Icons.headphones,
    Icons.emoji_events,
    Icons.bolt,
    Icons.local_gas_station,
    Icons.palette,
    Icons.science,
  ];

  static ValueNotifier<List<CardModel>> getCardsListenabled() {
    return cards;
  }

  static List<CardModel> getCards() {
    return cards.value;
  }

  static void makeCards(DifficultyLevels level) {
    cards.value.clear();
    cardIconList.shuffle();
    late int numberOfCards;
    switch (level) {
      case DifficultyLevels.easy:
        numberOfCards = 6;
        break;
      case DifficultyLevels.meduim:
        numberOfCards = 8;
        break;
      case DifficultyLevels.hard:
        numberOfCards = 10;
        break;
    }
    for (int i = 0; i < numberOfCards; i++) {
      cards.value.add(CardModel(icon: cardIconList[i]));
      cards.value.add(CardModel(icon: cardIconList[i]));
    }
    cards.value.shuffle(Random());
  }

  static void resetCards() {
    for (var card in cards.value) {
      card.reset();
    }
  }

  static void destroyCard(CardModel card) {
    cards.value = cards.value.where((item) => item != card).toList();
  }
}
