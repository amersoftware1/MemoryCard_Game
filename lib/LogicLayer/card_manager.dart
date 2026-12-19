import 'dart:math';
import '../Model/card.dart';
import 'package:flutter/material.dart';

class CardManager {
  //static final List<CardModel> _cards = [];
  static ValueNotifier<List<CardModel>> cards = ValueNotifier<List<CardModel>>(
    [],
  );

  static var cardIconList = [
    Icons.home,
    Icons.abc,
    Icons.ac_unit,
    Icons.access_alarm_sharp,

    Icons.zoom_in_outlined,
    Icons.macro_off,
    Icons.account_balance,
    Icons.account_circle_sharp,
  ];
  static ValueNotifier<List<CardModel>> getCardsListenabled() {
    return cards;
  }

  static List<CardModel> getCards() {
    return cards.value;
  }

  static void makeCards() {
    cards.value.clear();
    for (var icon in cardIconList) {
      cards.value.add(CardModel(icon: icon));
      cards.value.add(CardModel(icon: icon));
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
