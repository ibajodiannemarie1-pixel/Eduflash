import 'package:hive/hive.dart';
import 'package:flutter_application_1/features/flashcard_creator/data/datasources/flashcard_local_data_source.dart';
import 'package:flutter_application_1/features/flashcard_creator/data/models/flashcard_model.dart';

class FlashcardLocalDataSourceImpl implements FlashcardLocalDataSource {
  final Box<Flashcard> flashcardBox;

  FlashcardLocalDataSourceImpl({required this.flashcardBox});

  @override
  Future<Flashcard> createFlashcard(Flashcard flashcard) async {
    await flashcardBox.put(flashcard.id, flashcard);
    return flashcard;
  }

  @override
  Future<Flashcard> getFlashcard(String id) async {
    final flashcard = flashcardBox.get(id);
    if (flashcard == null) {
      throw Exception('Flashcard not found');
    }
    return flashcard;
  }

  @override
  Future<List<Flashcard>> getFlashcardsByDeckId(String deckId) async {
    final flashcards = flashcardBox.values
        .where((flashcard) => flashcard.deckId == deckId)
        .toList();
    return flashcards;
  }

  @override
  Future<Flashcard> updateFlashcard(Flashcard flashcard) async {
    await flashcardBox.put(flashcard.id, flashcard);
    return flashcard;
  }

  @override
  Future<void> deleteFlashcard(String id) async {
    await flashcardBox.delete(id);
  }

  @override
  Future<void> deleteAllFlashcardsByDeckId(String deckId) async {
    final keysToDelete = flashcardBox.keys
        .where((key) => flashcardBox.get(key)!.deckId == deckId)
        .toList();
    await flashcardBox.deleteAll(keysToDelete);
  }
}
