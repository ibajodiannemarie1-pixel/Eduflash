import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/core/error/failure.dart';
import 'package:flutter_application_1/features/study_mode/data/datasources/study_session_local_data_source.dart';
import 'package:flutter_application_1/features/study_mode/data/models/study_session_model.dart';

abstract class StudySessionRepository {
  Future<Either<Failure, StudySession>> createStudySession(
      StudySession session);
  Future<Either<Failure, StudySession>> getStudySession(String id);
  Future<Either<Failure, List<StudySession>>> getStudySessionsByDeckId(
      String deckId);
  Future<Either<Failure, List<StudySession>>> getStudySessionsByUserId(
      String userId);
  Future<Either<Failure, StudySession>> updateStudySession(
      StudySession session);
  Future<Either<Failure, void>> deleteStudySession(String id);
}

class StudySessionRepositoryImpl implements StudySessionRepository {
  final StudySessionLocalDataSource localDataSource;

  StudySessionRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, StudySession>> createStudySession(
      StudySession session) async {
    try {
      final result = await localDataSource.createStudySession(session);
      return Right(result);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to create study session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, StudySession>> getStudySession(String id) async {
    try {
      final result = await localDataSource.getStudySession(id);
      return Right(result);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to get study session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<StudySession>>> getStudySessionsByDeckId(
      String deckId) async {
    try {
      final result = await localDataSource.getStudySessionsByDeckId(deckId);
      return Right(result);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to get study sessions: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<StudySession>>> getStudySessionsByUserId(
      String userId) async {
    try {
      final result = await localDataSource.getStudySessionsByUserId(userId);
      return Right(result);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to get study sessions: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, StudySession>> updateStudySession(
      StudySession session) async {
    try {
      final result = await localDataSource.updateStudySession(session);
      return Right(result);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to update study session: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteStudySession(String id) async {
    try {
      await localDataSource.deleteStudySession(id);
      return const Right(null);
    } catch (e) {
      return Left(
          DatabaseFailure('Failed to delete study session: ${e.toString()}'));
    }
  }
}
