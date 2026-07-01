import 'package:hive/hive.dart';

/// ============================================================
/// USER PROGRESS — the single source of truth for XP, streaks,
/// completed lessons, and achievements. Saved to Hive (offline-first:
/// works with zero internet connection, syncs later if you add a backend).
/// ============================================================
class UserProgress extends HiveObject {
  int xp;
  int streakCount;
  DateTime? lastActiveDate;
  Set<String> completedLessonIds;
  Set<String> completedTopicIds;
  Set<String> unlockedAchievementIds;
  Map<String, String> notesByTopicId;

  UserProgress({
    this.xp = 0,
    this.streakCount = 0,
    this.lastActiveDate,
    Set<String>? completedLessonIds,
    Set<String>? completedTopicIds,
    Set<String>? unlockedAchievementIds,
    Map<String, String>? notesByTopicId,
  })  : completedLessonIds = completedLessonIds ?? {},
        completedTopicIds = completedTopicIds ?? {},
        unlockedAchievementIds = unlockedAchievementIds ?? {},
        notesByTopicId = notesByTopicId ?? {};

  /// Level is derived from XP so you never store two numbers that can
  /// drift out of sync — a common beginner bug ("desync" between
  /// two variables that should always agree).
  int get currentLevel => 1 + (xp ~/ 500); // every 500 XP = next level
  int get xpIntoCurrentLevel => xp % 500;
  double get levelProgress => xpIntoCurrentLevel / 500;
}

/// A TypeAdapter tells Hive how to convert UserProgress to/from bytes
/// for storage. Written manually here so the project runs without a
/// build_runner codegen step.
class UserProgressAdapter extends TypeAdapter<UserProgress> {
  @override
  final int typeId = 0;

  @override
  UserProgress read(BinaryReader reader) {
    final map = reader.readMap();
    return UserProgress(
      xp: map['xp'] as int? ?? 0,
      streakCount: map['streakCount'] as int? ?? 0,
      lastActiveDate: map['lastActiveDate'] != null
          ? DateTime.tryParse(map['lastActiveDate'] as String)
          : null,
      completedLessonIds:
          Set<String>.from(map['completedLessonIds'] as List? ?? []),
      completedTopicIds:
          Set<String>.from(map['completedTopicIds'] as List? ?? []),
      unlockedAchievementIds:
          Set<String>.from(map['unlockedAchievementIds'] as List? ?? []),
      notesByTopicId:
          Map<String, String>.from(map['notesByTopicId'] as Map? ?? {}),
    );
  }

  @override
  void write(BinaryWriter writer, UserProgress obj) {
    writer.writeMap({
      'xp': obj.xp,
      'streakCount': obj.streakCount,
      'lastActiveDate': obj.lastActiveDate?.toIso8601String(),
      'completedLessonIds': obj.completedLessonIds.toList(),
      'completedTopicIds': obj.completedTopicIds.toList(),
      'unlockedAchievementIds': obj.unlockedAchievementIds.toList(),
      'notesByTopicId': obj.notesByTopicId,
    });
  }
}

/// An unlockable badge shown on the Profile screen.
class Achievement {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final bool Function(UserProgress) isUnlocked;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.isUnlocked,
  });
}

final List<Achievement> allAchievements = [
  Achievement(
    id: 'first_lesson',
    title: 'First Step',
    description: 'Complete your first lesson',
    iconName: 'footprints',
    isUnlocked: (p) => p.completedLessonIds.isNotEmpty,
  ),
  Achievement(
    id: 'first_topic',
    title: 'Topic Master',
    description: 'Complete your first full topic',
    iconName: 'award',
    isUnlocked: (p) => p.completedTopicIds.isNotEmpty,
  ),
  Achievement(
    id: 'streak_7',
    title: 'Consistency',
    description: '7-day learning streak',
    iconName: 'flame',
    isUnlocked: (p) => p.streakCount >= 7,
  ),
  Achievement(
    id: 'xp_1000',
    title: 'Rising Engineer',
    description: 'Earn 1,000 XP',
    iconName: 'trending-up',
    isUnlocked: (p) => p.xp >= 1000,
  ),
  Achievement(
    id: 'xp_5000',
    title: 'AI Engineer',
    description: 'Earn 5,000 XP',
    iconName: 'cpu',
    isUnlocked: (p) => p.xp >= 5000,
  ),
];
