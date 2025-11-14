import 'package:hive/hive.dart';

part 'quiz_model.g.dart';

@HiveType(typeId: 3)
class Quiz extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String deckId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String? description;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  final DateTime updatedAt;

  @HiveField(6)
  final int totalQuestions;

  @HiveField(7)
  final int? timeLimit; // in minutes, null if no limit

  @HiveField(8)
  final bool shuffleQuestions;

  @HiveField(9)
  final bool showResults;

  Quiz({
    required this.id,
    required this.deckId,
    required this.title,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.totalQuestions,
    this.timeLimit,
    required this.shuffleQuestions,
    required this.showResults,
  });

  Quiz copyWith({
    String? id,
    String? deckId,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? totalQuestions,
    int? timeLimit,
    bool? shuffleQuestions,
    bool? showResults,
  }) {
    return Quiz(
      id: id ?? this.id,
      deckId: deckId ?? this.deckId,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      timeLimit: timeLimit ?? this.timeLimit,
      shuffleQuestions: shuffleQuestions ?? this.shuffleQuestions,
      showResults: showResults ?? this.showResults,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Quiz &&
        other.id == id &&
        other.deckId == deckId &&
        other.title == title &&
        other.description == description &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.totalQuestions == totalQuestions &&
        other.timeLimit == timeLimit &&
        other.shuffleQuestions == shuffleQuestions &&
        other.showResults == showResults;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        deckId.hashCode ^
        title.hashCode ^
        description.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode ^
        totalQuestions.hashCode ^
        timeLimit.hashCode ^
        shuffleQuestions.hashCode ^
        showResults.hashCode;
  }
}
