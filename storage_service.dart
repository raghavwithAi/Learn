import 'package:hive_flutter/hive_flutter.dart';
import '../models/progress_models.dart';

/// Wraps Hive (local, on-device database) so the rest of the app never
/// touches storage APIs directly — if you swap Hive for something else
/// later, only this file changes. This pattern is called a "repository".
class StorageService {
  static const _boxName = 'user_progress_box';
  static const _key = 'main';
  late Box<UserProgress> _box;

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserProgressAdapter());
    _box = await Hive.openBox<UserProgress>(_boxName);
  }

  UserProgress loadProgress() {
    return _box.get(_key) ?? UserProgress();
  }

  Future<void> saveProgress(UserProgress progress) async {
    await _box.put(_key, progress);
  }
}
