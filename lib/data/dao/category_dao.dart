import 'package:sqflite/sqflite.dart';
import '../database.dart';
import '../models/category.dart';

class CategoryDao {
  // Создать категорию
  Future<int> insertCategory(Category category) async {
    final db = await DatabaseHelper.instance.database;
    return await db.insert(
      'categories',
      category.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Получить одну категорию по id
  Future<Category?> getCategoryById(int id) async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Category.fromMap(maps.first);
    }
    return null;
  }

  // Получить все категории
  Future<List<Category>> getAllCategorys() async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query('categories', orderBy: 'date DESC');
    return maps.map((e) => Category.fromMap(e)).toList();
  }

  // Изменить категорию
  Future<int> updateCategory(Category category) async {
    final db = await DatabaseHelper.instance.database;
    return await db.update(
      'categories',
      category.toMap(),
      where: 'id = ?',
      whereArgs: [category.id],
    );
  }

  // Удалить категорию
  Future<int> deleteCategory(int id) async {
    final db = await DatabaseHelper.instance.database;
    return await db.delete(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
