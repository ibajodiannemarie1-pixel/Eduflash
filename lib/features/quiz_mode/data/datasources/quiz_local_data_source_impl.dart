import 'package:hive/hive.dart';
import 'package:flutter_application_1/features/quiz_mode/data/datasources/quiz_local_data_source.dart';
import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_model.dart';
import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_result_model.dart';

class QuizLocalDataSourceImpl implements QuizLocalDataSource {
  final Box<Quiz> quizBox;
  final Box<QuizResult> quizResultBox;

  QuizLocalDataSourceImpl({
    required this.quizBox,
    required this.quizResultBox,
  });

  @override
  Future<Quiz> createQuiz(Quiz quiz) async {
    await quizBox.put(quiz.id, quiz);
    return quiz;
  }

  @override
  Future<Quiz> getQuiz(String id) async {
    final quiz = quizBox.get(id);
    if (quiz == null) {
      throw Exception('Quiz not found');
    }
    return quiz;
  }

  @override
  Future<List<Quiz>> getQuizzesByDeckId(String deckId) async {
    final quizzes = quizBox.values
        .where((quiz) => quiz.deckId == deckId)
        .toList();
    return quizzes;
  }

  @override
  Future<Quiz> updateQuiz(Quiz quiz) async {
    await quizBox.put(quiz.id, quiz);
    return quiz;
  }

  @override
  Future<void> deleteQuiz(String id) async {
    await quizBox.delete(id);
  }

  @override
  Future<QuizResult> createQuizResult(QuizResult result) async {
    await quizResultBox.put(result.id, result);
    return result;
  }

  @override
  Future<QuizResult> getQuizResult(String id) async {
    final result = quizResultBox.get(id);
    if (result == null) {
      throw Exception('Quiz result not found');
    }
    return result;
  }

  @override
  Future<List<QuizResult>> getQuizResultsByQuizId(String quizId) async {
    final results = quizResultBox.values
        .where((result) => result.quizId == quizId)
        .toList();
    return results;
  }

  @override
  Future<List<QuizResult>> getQuizResultsByUserId(String userId) async {
    final results = quizResultBox.values
        .where((result) => result.userId == userId)
        .toList();
    return results;
  }

  @override
  Future<QuizResult> updateQuizResult(QuizResult result) async {
    await quizResultBox.put(result.id, result);
    return result;
  }

  @override
  Future<void> deleteQuizResult(String id) async {
    await quizResultBox.delete(id);
  }
}
