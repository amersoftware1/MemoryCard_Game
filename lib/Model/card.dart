import 'package:flutter/material.dart';

class CardModel {
  final IconData icon;
  bool _isFlipped = false;

  CardModel({required this.icon});

  bool isFlipped() {
    return _isFlipped;
  }

  void reset() {
    _isFlipped = false;
  }
}
