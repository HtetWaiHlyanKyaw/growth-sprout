import 'package:shared_preferences/shared_preferences.dart';

enum CourseStorageType { saved, cart }

class CourseStorageService {
  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  String _key(String userId, CourseStorageType type) =>
      '${userId}_${type.name}';

  Future<List<String>> getCourseIds(
    String userId,
    CourseStorageType type,
  ) async {
    final prefs = await _prefs;
    return prefs.getStringList(_key(userId, type)) ?? [];
  }

  Future<void> saveCourseIds(
    String userId,
    CourseStorageType type,
    List<String> ids,
  ) async {
    final prefs = await _prefs;
    await prefs.setStringList(_key(userId, type), ids);
  }

  Future<void> addCourseId(
    String userId,
    CourseStorageType type,
    String id,
  ) async {
    final ids = await getCourseIds(userId, type);
    if (!ids.contains(id)) {
      ids.add(id);
      await saveCourseIds(userId, type, ids);
    }
  }

  Future<void> removeCourseId(
    String userId,
    CourseStorageType type,
    String id,
  ) async {
    final ids = await getCourseIds(userId, type);

    ids.remove(id);
    await saveCourseIds(userId, type, ids);
  }

  Future<void> clear(String userId, CourseStorageType type) async {
    final prefs = await _prefs;
    await prefs.remove(_key(userId, type));
  }

  Future<bool> doesCourseIdExist(
    String userId,
    CourseStorageType type,
    String courseId,
  ) async {
    final ids = await getCourseIds(userId, type);
    return ids.contains(courseId);
  }
}
