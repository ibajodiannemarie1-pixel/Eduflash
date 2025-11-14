import 'package:flutter_application_1/features/flashcard_creator/data/models/flashcard_model.dart';

abstract class FlashcardLocalDataSource {
  Future<Flashcard> createFlashcard(Flashcard flashcard);
  Future<Flashcard> getFlashcard(String id);
  Future<List<Flashcard>> getFlashcardsByDeckId(String deckId);
  Future<Flashcard> updateFlashcard(Flashcard flashcard);
  Future<void> deleteFlashcard(String id);
  Future<void> deleteAllFlashcardsByDeckId(String deckId);
}
