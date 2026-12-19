import 'card_manager.dart';

class GameManager {
  static int numberOfFlipedCards = 0;
  static void makeCards() {}

  static bool canCardFlip() {
    if (numberOfFlipedCards == 2) {
      return false;
    }

    return true;
  }

  static void notifyCardFliped() {
    if (numberOfFlipedCards == 2) {
      resetCards();
    }
  }

  static void resetCards() {
    numberOfFlipedCards = 0;
    CardManager.resetCards();
  }
}
