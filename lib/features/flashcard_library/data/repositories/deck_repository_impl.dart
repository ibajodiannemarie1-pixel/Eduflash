import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/core/error/failure.dart';
import 'package:flutter_application_1/features/flashcard_library/data/datasources/deck_local_data_source.dart';
import 'package:flutter_application_1/features/flashcard_library/data/models/deck_model.dart';

abstract class DeckRepository {
  Future<Either<Failure, Deck>> createDeck(Deck deck);
  Future<Either<Failure, Deck>> getDeck(String id);
  Future<Either<Failure, List<Deck>>> getAllDecks();
  Future<Either<Failure, Deck>> updateDeck(Deck deck);
  Future<Either<Failure, void>> deleteDeck(String id);
}

class DeckRepositoryImpl implements DeckRepository {
  final DeckLocalDataSource localDataSource;

  DeckRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Deck>> createDeck(Deck deck) async {
    try {
      final result = await localDataSource.createDeck(deck);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to create deck: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Deck>> getDeck(String id) async {
    try {
      final result = await localDataSource.getDeck(id);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get deck: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Deck>>> getAllDecks() async {
    try {
      final result = await localDataSource.getAllDecks();
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get decks: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Deck>> updateDeck(Deck deck) async {
    try {
      final result = await localDataSource.updateDeck(deck);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to update deck: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDeck(String id) async {
    try {
      await localDataSource.deleteDeck(id);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure('Failed to delete deck: ${e.toString()}'));
    }
  }
}
