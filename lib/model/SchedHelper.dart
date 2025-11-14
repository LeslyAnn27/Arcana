import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart' as sql;

class SchedHelper {
  static Future<void> createTable(sql.Database database) async {
    await database.execute('''
      CREATE TABLE scheds(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        start TEXT,
        end TEXT,
        subject TEXT,
        date TEXT
      )
    ''');
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      'sched.db',
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTable(database);
      },
    );
  }

  static Future<int> createSched(
      String start, String end, String subject, String date) async {
    final db = await SchedHelper.db();

    final data = {'start': start, 'end': end, 'subject': subject, 'date': date};
    final id = await db.insert('scheds', data,
        conflictAlgorithm: sql.ConflictAlgorithm.replace);
    return id;
  }

  static Future<List<Map<String, dynamic>>> getScheds() async {
    final db = await SchedHelper.db();
    return db.query('scheds', orderBy: "id");
  }

  static Future<List<Map<String, dynamic>>> getSched(int id) async {
    final db = await SchedHelper.db();
    return db.query('scheds', where: "id = ?", whereArgs: [id], limit: 1);
  }

  static Future<int> updateSched(
      int id, String start, String end, String subject, String date) async {
    final db = await SchedHelper.db();

    final data = {'start': start, 'end': end, 'subject': subject, 'date': date};

    final result =
        await db.update('scheds', data, where: "id = ?", whereArgs: [id]);
    return result;
  }

  static Future<void> deleteSched(int id) async {
    final db = await SchedHelper.db();
    try {
      await db.delete("scheds", where: "id = ?", whereArgs: [id]);
    } catch (err) {
      debugPrint("Something went wrong when deleting an Item: $err");
    }
  }
}
