import 'package:sqflite/sqflite.dart';
import '../database.dart';
import '../models/operation.dart';

class OperationDao {
  // Создать операцию
  Future<int> insertOperation(Operation operation) async {
    final db = await DatabaseHelper.instance.database;
    return await db.insert(
      'operations',
      operation.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Получить одну операцию по id
  Future<Operation?> getOperationById(int id) async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query(
      'operations',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Operation.fromMap(maps.first);
    }
    return null;
  }

  // Получить все операции
  Future<List<Operation>> getAllOperations() async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query('operations', orderBy: 'date DESC');
    return maps.map((e) => Operation.fromMap(e)).toList();
  }

  // Изменить операцию
  Future<int> updateOperation(Operation operation) async {
    final db = await DatabaseHelper.instance.database;
    return await db.update(
      'operations',
      operation.toMap(),
      where: 'id = ?',
      whereArgs: [operation.id],
    );
  }

  // Удалить операцию
  Future<int> deleteOperation(int id) async {
    final db = await DatabaseHelper.instance.database;
    return await db.delete(
      'operations',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
