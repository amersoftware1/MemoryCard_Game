import 'card_manager.dart';

class GameManager {
  static int numberOfFlipedCards = 0;
  static void makeCards() {}
  static int numberOfMoves = 0;

  static bool canCardFlip() {
    return true;
    if (numberOfFlipedCards == 2) {
      return false;
    }

    return true;
  }

  static void notifyCardFliped() {
    numberOfMoves++;
    if (numberOfFlipedCards == 2) {
      resetCards();
    }
  }

  static void resetCards() {
    numberOfFlipedCards = 0;
    CardManager.resetCards();
  }
}
