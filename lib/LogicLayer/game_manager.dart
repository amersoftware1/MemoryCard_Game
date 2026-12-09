import 'card_manager.dart';

class GameManager {
  static int numberOfFlipedCards = 0;

  static bool canCardFlip() {
    return numberOfFlipedCards == 2 ? false : true;
  }

  static void resetCards() {
    numberOfFlipedCards = 0;
    CardManager.resetCards();
  }
}
