import 'package:hive/hive.dart';
import 'package:flutter_application_1/features/study_mode/data/datasources/study_session_local_data_source.dart';
import 'package:flutter_application_1/features/study_mode/data/models/study_session_model.dart';

class StudySessionLocalDataSourceImpl implements StudySessionLocalDataSource {
  final Box<StudySession> studySessionBox;

  StudySessionLocalDataSourceImpl({required this.studySessionBox});

  @override
  Future<StudySession> createStudySession(StudySession session) async {
    await studySessionBox.put(session.id, session);
    return session;
  }

  @override
  Future<StudySession> getStudySession(String id) async {
    final session = studySessionBox.get(id);
    if (session == null) {
      throw Exception('Study session not found');
    }
    return session;
  }

  @override
  Future<List<StudySession>> getStudySessionsByDeckId(String deckId) async {
    final sessions = studySessionBox.values
        .where((session) => session.deckId == deckId)
        .toList();
    return sessions;
  }

  @override
  Future<List<StudySession>> getStudySessionsByUserId(String userId) async {
    final sessions = studySessionBox.values
        .where((session) => session.userId == userId)
        .toList();
    return sessions;
  }

  @override
  Future<StudySession> updateStudySession(StudySession session) async {
    await studySessionBox.put(session.id, session);
    return session;
  }

  @override
  Future<void> deleteStudySession(String id) async {
    await studySessionBox.delete(id);
  }
}
