import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_model.dart';
import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_result_model.dart';

abstract class QuizLocalDataSource {
  Future<Quiz> createQuiz(Quiz quiz);
  Future<Quiz> getQuiz(String id);
  Future<List<Quiz>> getQuizzesByDeckId(String deckId);
  Future<Quiz> updateQuiz(Quiz quiz);
  Future<void> deleteQuiz(String id);
  Future<QuizResult> createQuizResult(QuizResult result);
  Future<QuizResult> getQuizResult(String id);
  Future<List<QuizResult>> getQuizResultsByQuizId(String quizId);
  Future<List<QuizResult>> getQuizResultsByUserId(String userId);
  Future<QuizResult> updateQuizResult(QuizResult result);
  Future<void> deleteQuizResult(String id);
}
