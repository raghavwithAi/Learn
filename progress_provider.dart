import 'package:flutter/foundation.dart';
import '../core/models/content_models.dart';
import '../core/models/progress_models.dart';
import '../core/services/storage_service.dart';

/// A `ChangeNotifier` is a class that can shout "I changed!" to every
/// widget listening to it. When you call `notifyListeners()`, every
/// screen using `context.watch<ProgressProvider>()` rebuilds automatically.
/// This is the "state management" glue for the whole app.
class ProgressProvider extends ChangeNotifier {
  final StorageService _storage;
  late UserProgress _progress;
  List<String> _newlyUnlockedAchievementIds = [];

  ProgressProvider(this._storage) {
    _progress = _storage.loadProgress();
    _updateStreakOnOpen();
  }

  UserProgress get progress => _progress;
  int get xp => _progress.xp;
  int get streak => _progress.streakCount;
  int get level => _progress.currentLevel;
  double get levelProgress => _progress.levelProgress;
  List<String> get newlyUnlockedAchievementIds => _newlyUnlockedAchievementIds;

  bool isLessonComplete(String lessonId) =>
      _progress.completedLessonIds.contains(lessonId);
  bool isTopicComplete(String topicId) =>
      _progress.completedTopicIds.contains(topicId);

  /// Call once when the app opens: if the user was active yesterday,
  /// bump the streak. If they missed a day, reset it. If already
  /// active today, do nothing.
  void _updateStreakOnOpen() {
    final now = DateTime.now();
    final last = _progress.lastActiveDate;
    if (last == null) {
      _progress.streakCount = 1;
    } else {
      final daysSince = DateTime(now.year, now.month, now.day)
          .difference(DateTime(last.year, last.month, last.day))
          .inDays;
      if (daysSince == 1) {
        _progress.streakCount += 1;
      } else if (daysSince > 1) {
        _progress.streakCount = 1;
      }
      // daysSince == 0 → already counted today, leave as-is
    }
    _progress.lastActiveDate = now;
    _persist();
  }

  Future<void> completeLesson(Lesson lesson) async {
    if (_progress.completedLessonIds.contains(lesson.id)) return;
    _progress.completedLessonIds.add(lesson.id);
    _progress.xp += lesson.xp;
    await _checkAchievements();
    await _persist();
  }

  Future<void> completeQuiz(Topic topic, int correctAnswers) async {
    _progress.xp += correctAnswers * 5;
    await _persist();
  }

  Future<void> completeTopic(Topic topic) async {
    if (_progress.completedTopicIds.contains(topic.id)) return;
    _progress.completedTopicIds.add(topic.id);
    _progress.xp += 30; // final-project completion bonus
    await _checkAchievements();
    await _persist();
  }

  Future<void> saveNote(String topicId, String note) async {
    _progress.notesByTopicId[topicId] = note;
    await _persist();
  }

  String? noteFor(String topicId) => _progress.notesByTopicId[topicId];

  /// A topic is locked until every prerequisite topic is completed —
  /// this is what enforces "beginner to advanced" ordering.
  bool isTopicUnlocked(Topic topic) {
    if (topic.prerequisiteTopicIds.isEmpty) return true;
    return topic.prerequisiteTopicIds
        .every((id) => _progress.completedTopicIds.contains(id));
  }

  Future<void> _checkAchievements() async {
    final newly = <String>[];
    for (final a in allAchievements) {
      if (!_progress.unlockedAchievementIds.contains(a.id) &&
          a.isUnlocked(_progress)) {
        _progress.unlockedAchievementIds.add(a.id);
        newly.add(a.id);
      }
    }
    _newlyUnlockedAchievementIds = newly;
  }

  void clearNewAchievements() {
    _newlyUnlockedAchievementIds = [];
  }

  Future<void> _persist() async {
    await _storage.saveProgress(_progress);
    notifyListeners();
  }
}
