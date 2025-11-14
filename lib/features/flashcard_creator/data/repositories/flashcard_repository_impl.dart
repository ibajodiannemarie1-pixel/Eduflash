import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/core/error/failure.dart';
import 'package:flutter_application_1/features/flashcard_creator/data/datasources/flashcard_local_data_source.dart';
import 'package:flutter_application_1/features/flashcard_creator/data/models/flashcard_model.dart';

abstract class FlashcardRepository {
  Future<Either<Failure, Flashcard>> createFlashcard(Flashcard flashcard);
  Future<Either<Failure, Flashcard>> getFlashcard(String id);
  Future<Either<Failure, List<Flashcard>>> getFlashcardsByDeckId(String deckId);
  Future<Either<Failure, Flashcard>> updateFlashcard(Flashcard flashcard);
  Future<Either<Failure, void>> deleteFlashcard(String id);
  Future<Either<Failure, void>> deleteAllFlashcardsByDeckId(String deckId);
}

class FlashcardRepositoryImpl implements FlashcardRepository {
  final FlashcardLocalDataSource localDataSource;

  FlashcardRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Flashcard>> createFlashcard(
      Flashcard flashcard) async {
    try {
      final result = await localDataSource.createFlashcard(flashcard);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to create flashcard: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Flashcard>> getFlashcard(String id) async {
    try {
      final result = await localDataSource.getFlashcard(id);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get flashcard: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Flashcard>>> getFlashcardsByDeckId(
      String deckId) async {
    try {
      final result = await localDataSource.getFlashcardsByDeckId(deckId);
      return Right(result);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to get flashcards: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Flashcard>> updateFlashcard(
      Flashcard flashcard) async {
    try {
      final result = await localDataSource.updateFlashcard(flashcard);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to update flashcard: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFlashcard(String id) async {
    try {
      await localDataSource.deleteFlashcard(id);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure('Failed to delete flashcard: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAllFlashcardsByDeckId(
      String deckId) async {
    try {
      await localDataSource.deleteAllFlashcardsByDeckId(deckId);
      return const Right(null);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to delete flashcards: ${e.toString()}'));
    }
  }
}
