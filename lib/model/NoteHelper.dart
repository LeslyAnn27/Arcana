import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart' as sql;

class NoteHelper {
  static Future<void> createTable(sql.Database database) async {
    await database.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT,
        body TEXT
      )
    ''');
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      'note.db',
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTable(database);
      },
    );
  }

  static Future<int> createNote(String title, String? body) async {
    final db = await NoteHelper.db();

    final data = {'title': title, 'body': body};
    final id = await db.insert('notes', data,
        conflictAlgorithm: sql.ConflictAlgorithm.replace);
    return id;
  }

  static Future<List<Map<String, dynamic>>> getNotes() async {
    final db = await NoteHelper.db();
    return db.query('notes', orderBy: "id");
  }

  static Future<List<Map<String, dynamic>>> getNote(int id) async {
    final db = await NoteHelper.db();
    return db.query('notes', where: "id = ?", whereArgs: [id], limit: 1);
  }

  static Future<int> updateNote(int id, String title, String? body) async {
    final db = await NoteHelper.db();

    final data = {
      'title': title,
      'body': body,
    };

    final result =
        await db.update('notes', data, where: "id = ?", whereArgs: [id]);
    return result;
  }

  static Future<void> deleteNote(int id) async {
    final db = await NoteHelper.db();
    try {
      await db.delete("notes", where: "id = ?", whereArgs: [id]);
    } catch (err) {
      debugPrint("Something went wrong when deleting an Item: $err");
    }
  }
}
