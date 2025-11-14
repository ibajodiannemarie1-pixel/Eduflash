import 'package:flutter_application_1/features/study_mode/data/models/study_session_model.dart';

abstract class StudySessionLocalDataSource {
  Future<StudySession> createStudySession(StudySession session);
  Future<StudySession> getStudySession(String id);
  Future<List<StudySession>> getStudySessionsByDeckId(String deckId);
  Future<List<StudySession>> getStudySessionsByUserId(String userId);
  Future<StudySession> updateStudySession(StudySession session);
  Future<void> deleteStudySession(String id);
}
