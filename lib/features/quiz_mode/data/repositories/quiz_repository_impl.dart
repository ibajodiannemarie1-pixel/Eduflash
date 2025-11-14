import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/core/error/failure.dart';
import 'package:flutter_application_1/features/quiz_mode/data/datasources/quiz_local_data_source.dart';
import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_model.dart';
import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_result_model.dart';

abstract class QuizRepository {
  Future<Either<Failure, Quiz>> createQuiz(Quiz quiz);
  Future<Either<Failure, Quiz>> getQuiz(String id);
  Future<Either<Failure, List<Quiz>>> getQuizzesByDeckId(String deckId);
  Future<Either<Failure, Quiz>> updateQuiz(Quiz quiz);
  Future<Either<Failure, void>> deleteQuiz(String id);
  Future<Either<Failure, QuizResult>> createQuizResult(QuizResult result);
  Future<Either<Failure, QuizResult>> getQuizResult(String id);
  Future<Either<Failure, List<QuizResult>>> getQuizResultsByQuizId(
      String quizId);
  Future<Either<Failure, List<QuizResult>>> getQuizResultsByUserId(
      String userId);
  Future<Either<Failure, QuizResult>> updateQuizResult(QuizResult result);
  Future<Either<Failure, void>> deleteQuizResult(String id);
}

class QuizRepositoryImpl implements QuizRepository {
  final QuizLocalDataSource localDataSource;

  QuizRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Quiz>> createQuiz(Quiz quiz) async {
    try {
      final result = await localDataSource.createQuiz(quiz);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to create quiz: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Quiz>> getQuiz(String id) async {
    try {
      final result = await localDataSource.getQuiz(id);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get quiz: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Quiz>>> getQuizzesByDeckId(String deckId) async {
    try {
      final result = await localDataSource.getQuizzesByDeckId(deckId);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get quizzes: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Quiz>> updateQuiz(Quiz quiz) async {
    try {
      final result = await localDataSource.updateQuiz(quiz);
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure('Failed to update quiz: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteQuiz(String id) async {
    try {
      await localDataSource.deleteQuiz(id);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure('Failed to delete quiz: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, QuizResult>> createQuizResult(QuizResult result) async {
    try {
      final createdResult = await localDataSource.createQuizResult(result);
      return Right(createdResult);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to create quiz result: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, QuizResult>> getQuizResult(String id) async {
    try {
      final result = await localDataSource.getQuizResult(id);
      return Right(result);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to get quiz result: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<QuizResult>>> getQuizResultsByQuizId(
      String quizId) async {
    try {
      final results = await localDataSource.getQuizResultsByQuizId(quizId);
      return Right(results);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get quiz results: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<QuizResult>>> getQuizResultsByUserId(
      String userId) async {
    try {
      final results = await localDataSource.getQuizResultsByUserId(userId);
      return Right(results);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get quiz results: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, QuizResult>> updateQuizResult(QuizResult result) async {
    try {
      final updatedResult = await localDataSource.updateQuizResult(result);
      return Right(updatedResult);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to update quiz result: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteQuizResult(String id) async {
    try {
      await localDataSource.deleteQuizResult(id);
      return const Right(null);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to delete quiz result: ${e.toString()}'));
    }
  }
}
