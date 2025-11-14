import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart' as sql;

class TaskHelper {
  static Future<void> createTable(sql.Database database) async {
    await database.execute('''
      CREATE TABLE tasks(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT,
        body TEXT
      )
    ''');
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      'task.db',
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTable(database);
      },
    );
  }

  static Future<int> createTask(String title, String? body) async {
    final db = await TaskHelper.db();

    final data = {'title': title, 'body': body};
    final id = await db.insert('tasks', data,
        conflictAlgorithm: sql.ConflictAlgorithm.replace);
    return id;
  }

  static Future<List<Map<String, dynamic>>> getTasks() async {
    final db = await TaskHelper.db();
    return db.query('tasks', orderBy: "id");
  }

  static Future<List<Map<String, dynamic>>> getTask(int id) async {
    final db = await TaskHelper.db();
    return db.query('tasks', where: "id = ?", whereArgs: [id], limit: 1);
  }

  static Future<int> updateTask(int id, String title, String? body) async {
    final db = await TaskHelper.db();

    final data = {
      'title': title,
      'body': body,
    };

    final result =
        await db.update('tasks', data, where: "id = ?", whereArgs: [id]);
    return result;
  }

  static Future<void> deleteTask(int id) async {
    final db = await TaskHelper.db();
    try {
      await db.delete("tasks", where: "id = ?", whereArgs: [id]);
    } catch (err) {
      debugPrint("Something went wrong when deleting an Item: $err");
    }
  }
}
