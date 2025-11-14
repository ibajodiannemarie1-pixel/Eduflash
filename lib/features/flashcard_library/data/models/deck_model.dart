import 'package:hive/hive.dart';

part 'deck_model.g.dart';

@HiveType(typeId: 1)
class Deck extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String? description;

  @HiveField(3)
  final String? imageUrl;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  final DateTime updatedAt;

  @HiveField(6)
  final String category;

  @HiveField(7)
  final int cardCount;

  @HiveField(8)
  final bool isPublic;

  @HiveField(9)
  final String authorId;

  Deck({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.category,
    required this.cardCount,
    required this.isPublic,
    required this.authorId,
  });

  Deck copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? category,
    int? cardCount,
    bool? isPublic,
    String? authorId,
  }) {
    return Deck(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      category: category ?? this.category,
      cardCount: cardCount ?? this.cardCount,
      isPublic: isPublic ?? this.isPublic,
      authorId: authorId ?? this.authorId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Deck &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.imageUrl == imageUrl &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.category == category &&
        other.cardCount == cardCount &&
        other.isPublic == isPublic &&
        other.authorId == authorId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        description.hashCode ^
        imageUrl.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode ^
        category.hashCode ^
        cardCount.hashCode ^
        isPublic.hashCode ^
        authorId.hashCode;
  }
}
