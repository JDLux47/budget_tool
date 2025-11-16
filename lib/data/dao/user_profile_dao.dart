import 'package:sqflite/sqflite.dart';
import '../database.dart';
import '../models/user_profile.dart';

class UserProfileDao {
  // Получить настройки профиля
  Future<UserProfile?> getUserProfile() async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query('userProfile', limit: 1);
    if (maps.isNotEmpty) {
      return UserProfile.fromMap(maps.first);
    }
    return null;
  }

  // Изменить настройки профиля
  Future<void> upsertUserProfile(UserProfile profile) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert(
      'userProfile',
      profile.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}