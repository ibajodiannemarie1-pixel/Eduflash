import 'package:hive/hive.dart';

part 'study_session_model.g.dart';

@HiveType(typeId: 2)
class StudySession extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String deckId;

  @HiveField(2)
  final String userId;

  @HiveField(3)
  final DateTime startedAt;

  @HiveField(4)
  final DateTime? completedAt;

  @HiveField(5)
  final int totalCards;

  @HiveField(6)
  final int reviewedCards;

  @HiveField(7)
  final int masteredCards;

  @HiveField(8)
  final double averageTimePerCard; // in seconds

  StudySession({
    required this.id,
    required this.deckId,
    required this.userId,
    required this.startedAt,
    this.completedAt,
    required this.totalCards,
    required this.reviewedCards,
    required this.masteredCards,
    required this.averageTimePerCard,
  });

  StudySession copyWith({
    String? id,
    String? deckId,
    String? userId,
    DateTime? startedAt,
    DateTime? completedAt,
    int? totalCards,
    int? reviewedCards,
    int? masteredCards,
    double? averageTimePerCard,
  }) {
    return StudySession(
      id: id ?? this.id,
      deckId: deckId ?? this.deckId,
      userId: userId ?? this.userId,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      totalCards: totalCards ?? this.totalCards,
      reviewedCards: reviewedCards ?? this.reviewedCards,
      masteredCards: masteredCards ?? this.masteredCards,
      averageTimePerCard: averageTimePerCard ?? this.averageTimePerCard,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is StudySession &&
        other.id == id &&
        other.deckId == deckId &&
        other.userId == userId &&
        other.startedAt == startedAt &&
        other.completedAt == completedAt &&
        other.totalCards == totalCards &&
        other.reviewedCards == reviewedCards &&
        other.masteredCards == masteredCards &&
        other.averageTimePerCard == averageTimePerCard;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        deckId.hashCode ^
        userId.hashCode ^
        startedAt.hashCode ^
        completedAt.hashCode ^
        totalCards.hashCode ^
        reviewedCards.hashCode ^
        masteredCards.hashCode ^
        averageTimePerCard.hashCode;
  }
}
