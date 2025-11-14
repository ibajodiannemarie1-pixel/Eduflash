import 'package:hive/hive.dart';

part 'quiz_result_model.g.dart';

@HiveType(typeId: 4)
class QuizResult extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String quizId;

  @HiveField(2)
  final String userId;

  @HiveField(3)
  final DateTime attemptedAt;

  @HiveField(4)
  final int totalQuestions;

  @HiveField(5)
  final int correctAnswers;

  @HiveField(6)
  final double score; // percentage

  @HiveField(7)
  final int? timeTaken; // in seconds

  @HiveField(8)
  final List<bool> answers; // true for correct, false for incorrect

  QuizResult({
    required this.id,
    required this.quizId,
    required this.userId,
    required this.attemptedAt,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.score,
    this.timeTaken,
    required this.answers,
  });

  QuizResult copyWith({
    String? id,
    String? quizId,
    String? userId,
    DateTime? attemptedAt,
    int? totalQuestions,
    int? correctAnswers,
    double? score,
    int? timeTaken,
    List<bool>? answers,
  }) {
    return QuizResult(
      id: id ?? this.id,
      quizId: quizId ?? this.quizId,
      userId: userId ?? this.userId,
      attemptedAt: attemptedAt ?? this.attemptedAt,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      score: score ?? this.score,
      timeTaken: timeTaken ?? this.timeTaken,
      answers: answers ?? this.answers,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is QuizResult &&
        other.id == id &&
        other.quizId == quizId &&
        other.userId == userId &&
        other.attemptedAt == attemptedAt &&
        other.totalQuestions == totalQuestions &&
        other.correctAnswers == correctAnswers &&
        other.score == score &&
        other.timeTaken == timeTaken &&
        other.answers == answers;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        quizId.hashCode ^
        userId.hashCode ^
        attemptedAt.hashCode ^
        totalQuestions.hashCode ^
        correctAnswers.hashCode ^
        score.hashCode ^
        timeTaken.hashCode ^
        answers.hashCode;
  }
}
