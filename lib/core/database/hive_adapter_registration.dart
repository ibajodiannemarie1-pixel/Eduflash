import 'package:hive/hive.dart';
import 'package:flutter_application_1/features/flashcard_creator/data/models/flashcard_model.dart';
import 'package:flutter_application_1/features/flashcard_library/data/models/deck_model.dart';
import 'package:flutter_application_1/features/study_mode/data/models/study_session_model.dart';
import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_model.dart';
import 'package:flutter_application_1/features/quiz_mode/data/models/quiz_result_model.dart';

/// Centrally register all Hive adapters for the EduFlash application.
/// Call this method in main.dart before initializing Hive boxes.
Future<void> registerHiveAdapters() async {
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(FlashcardAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(DeckAdapter());
  }
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(StudySessionAdapter());
  }
  if (!Hive.isAdapterRegistered(3)) {
    Hive.registerAdapter(QuizAdapter());
  }
  if (!Hive.isAdapterRegistered(4)) {
    Hive.registerAdapter(QuizResultAdapter());
  }
}
