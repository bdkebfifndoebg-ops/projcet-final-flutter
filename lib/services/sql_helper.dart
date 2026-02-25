
import 'package:sqflite/sqflite.dart'  as sql ;
import 'package:path/path.dart';
class SQLHelper {

  static Future<void> createTables(sql.Database database) async {

    await database.execute("""
      CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT,
        description TEXT,
        firebaseId TEXT,
        createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )
    """);
  }

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      "note.db",
      version: 2,
      onCreate: (sql.Database database, int version) async {
        await createTables(database);
      },
    );
  }


  static Future<int> createItem(String title, String description) async {
    final db = await SQLHelper.db();

    final data = {
      'title': title,
      'description': description,
    };

    return await db.insert(
      'items',
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
  }

  static Future<List<Map<String, dynamic>>> getItem(int id) async {
    final db = await SQLHelper.db();

    return await db.query(
      "items",
      where: "id = ?",
      whereArgs: [id],
      limit: 1,
    );
  }

  static Future<List<Map<String, dynamic>>> getItems() async {
    final db = await SQLHelper.db();

    return await db.query("items", orderBy: "id");
  }

  static Future<int> updateItem(int id, String title, String description) async {
    final db = await SQLHelper.db();

    final data = {
      'title': title,
      'description': description,
    };

    return await db.update(
      "items",
      data,
      where: "id = ?",
      whereArgs: [id],
    );
  }

  static Future<void> deleteItem(int id) async {
    final db = await SQLHelper.db();

    try {
      await db.delete(
        "items",
        where: "id = ?",
        whereArgs: [id],
      );
    } catch (err) {
      print("error: $err");
    }
  }
  static Future<int> updateItemFirebaseId(int id, String firebaseId) async {
    final db = await SQLHelper.db();
    final data = {
      'firebaseId': firebaseId,
    };
    return await db.update(
      "items",
      data,
      where: "id = ?",
      whereArgs: [id],
    );
  }





}