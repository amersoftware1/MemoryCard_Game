import 'dart:math';
import '../Model/card.dart';
import 'package:flutter/material.dart';

class CardManager {
  static final List<CardModel> _cards = [];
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

  static List<CardModel> getCards() {
    if (_cards.isEmpty) {
      makeCards();
    }
    return _cards;
  }

  static void makeCards() {
    _cards.clear();
    for (var icon in cardIconList) {
      _cards.add(CardModel(icon: icon));
      _cards.add(CardModel(icon: icon));
    }
    _cards.shuffle(Random());
  }

  static void resetCards() {
    for (var card in _cards) {
      card.reset();
    }
  }
}
