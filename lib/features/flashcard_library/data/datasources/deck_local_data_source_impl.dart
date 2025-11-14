import 'package:hive/hive.dart';
import 'package:flutter_application_1/features/flashcard_library/data/datasources/deck_local_data_source.dart';
import 'package:flutter_application_1/features/flashcard_library/data/models/deck_model.dart';

class DeckLocalDataSourceImpl implements DeckLocalDataSource {
  final Box<Deck> deckBox;

  DeckLocalDataSourceImpl({required this.deckBox});

  @override
  Future<Deck> createDeck(Deck deck) async {
    await deckBox.put(deck.id, deck);
    return deck;
  }

  @override
  Future<Deck> getDeck(String id) async {
    final deck = deckBox.get(id);
    if (deck == null) {
      throw Exception('Deck not found');
    }
    return deck;
  }

  @override
  Future<List<Deck>> getAllDecks() async {
    return deckBox.values.toList();
  }

  @override
  Future<Deck> updateDeck(Deck deck) async {
    await deckBox.put(deck.id, deck);
    return deck;
  }

  @override
  Future<void> deleteDeck(String id) async {
    await deckBox.delete(id);
  }
}
