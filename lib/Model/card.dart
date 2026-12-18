import 'package:flutter/material.dart';

class CardModel {
  final IconData icon;
  bool _isFlipped = false;

  CardModel({required this.icon});

  bool isFlipped() {
    return _isFlipped;
  }

  void flip() {
    _isFlipped = !_isFlipped;
  }

  void reset() {
    _isFlipped = false;
  }
}
