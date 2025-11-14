import 'package:flutter_application_1/features/flashcard_library/data/models/deck_model.dart';

abstract class DeckLocalDataSource {
  Future<Deck> createDeck(Deck deck);
  Future<Deck> getDeck(String id);
  Future<List<Deck>> getAllDecks();
  Future<Deck> updateDeck(Deck deck);
  Future<void> deleteDeck(String id);
}
