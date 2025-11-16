import 'package:sqflite/sqflite.dart';
import '../database.dart';
import '../models/account.dart';

class OperationDao {
  // Создать операцию
  Future<int> insertOperation(Account account) async {
    final db = await DatabaseHelper.instance.database;
    return await db.insert(
      'accounts',
      account.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Получить одну операцию по id
  Future<Account?> getOperationById(int id) async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query(
      'accounts',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Account.fromMap(maps.first);
    }
    return null;
  }

  // Получить все операции
  Future<List<Account>> getAllOperations() async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query('accounts', orderBy: 'date DESC');
    return maps.map((e) => Account.fromMap(e)).toList();
  }

  // Изменить операцию
  Future<int> updateOperation(Account account) async {
    final db = await DatabaseHelper.instance.database;
    return await db.update(
      'accounts',
      account.toMap(),
      where: 'id = ?',
      whereArgs: [account.id],
    );
  }

  // Удалить операцию
  Future<int> deleteOperation(int id) async {
    final db = await DatabaseHelper.instance.database;
    return await db.delete(
      'accounts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
