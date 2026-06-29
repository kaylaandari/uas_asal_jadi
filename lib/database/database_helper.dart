import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();

    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'recipes.db');

    return await openDatabase(
      path,
      version: 4,

      onCreate: (db, version) async {
        await db.execute('''
      CREATE TABLE saved_recipes(
        id TEXT,
        title TEXT,
        userEmail TEXT,
        PRIMARY KEY(id, userEmail)
      )
      ''');

        await db.execute('''
      CREATE TABLE recent_recipes(
        id TEXT,
        userEmail TEXT,
        viewedAt INTEGER,
        PRIMARY KEY(id, userEmail)
      )
      ''');

        await db.execute('''
      CREATE TABLE liked_recipes(
        id TEXT,
        userEmail TEXT,
        PRIMARY KEY(id, userEmail)
      )
      ''');
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute("DROP TABLE IF EXISTS saved_recipes");

        await db.execute('''
      CREATE TABLE saved_recipes(
        id TEXT,
        title TEXT,
        userEmail TEXT,
        PRIMARY KEY(id,userEmail)
      )
      ''');

        await db.execute("DROP TABLE IF EXISTS liked_recipes");

        await db.execute('''
      CREATE TABLE liked_recipes(
        id TEXT,
        userEmail TEXT,
        PRIMARY KEY(id,userEmail)
      )
      ''');

        await db.execute("DROP TABLE IF EXISTS recent_recipes");

        await db.execute('''
      CREATE TABLE recent_recipes(
        id TEXT,
        userEmail TEXT,
        viewedAt INTEGER,
        PRIMARY KEY(id,userEmail)
      )
      ''');
      },
    );
  }

  static Future<List<Map<String, dynamic>>> getRecentRecipes(
    String userEmail,
  ) async {
    final db = await database;

    return await db.query(
      "recent_recipes",
      where: "userEmail = ?",
      whereArgs: [userEmail],
      orderBy: "viewedAt DESC",
    );
  }

  static Future<void> clearRecentRecipes(String userEmail) async {
    final db = await database;

    await db.delete(
      "recent_recipes",
      where: "userEmail = ?",
      whereArgs: [userEmail],
    );
  }

  static Future<void> insertRecentRecipe({
    required String id,
    required String userEmail,
  }) async {
    final db = await database;

    await db.insert("recent_recipes", {
      "id": id,
      "userEmail": userEmail,
      "viewedAt": DateTime.now().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<void> saveRecipe({
    required String id,
    required String title,
    required String userEmail,
  }) async {
    final db = await database;

    await db.insert('saved_recipes', {
      'id': id,
      'title': title,
      'userEmail': userEmail,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<void> saveLikedRecipe({
    required String id,
    required String userEmail,
  }) async {
    final db = await database;

    await db.insert('liked_recipes', {
      'id': id,
      'userEmail': userEmail,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<void> removeLikedRecipe(String id, String userEmail) async {
    final db = await database;

    await db.delete(
      'liked_recipes',
      where: 'id = ? AND userEmail = ?',
      whereArgs: [id, userEmail],
    );
  }

  static Future<List<Map<String, dynamic>>> getLikedRecipes(
    String userEmail,
  ) async {
    final db = await database;

    return await db.query(
      'liked_recipes',
      where: 'userEmail = ?',
      whereArgs: [userEmail],
    );
  }

  static Future<void> removeRecipe(String id, String userEmail) async {
    final db = await database;

    await db.delete(
      'saved_recipes',
      where: 'id = ? AND userEmail = ?',
      whereArgs: [id, userEmail],
    );
  }

  static Future<List<Map<String, dynamic>>> getSavedRecipes(
    String userEmail,
  ) async {
    final db = await database;

    return await db.query(
      'saved_recipes',
      where: 'userEmail = ?',
      whereArgs: [userEmail],
    );
  }

  static Future<bool> isRecipeSaved(String id, String userEmail) async {
    final db = await database;

    final result = await db.query(
      'saved_recipes',
      where: 'id = ? AND userEmail = ?',
      whereArgs: [id, userEmail],
    );

    return result.isNotEmpty;
  }

  static Future<void> deleteRecentRecipe(String id, String userEmail) async {
    final db = await database;

    await db.delete(
      "recent_recipes",
      where: "id = ? AND userEmail = ?",
      whereArgs: [id, userEmail],
    );
  }

  static Future<void> updateRecipeTitle(String id, String newTitle) async {
    final db = await database;

    await db.update(
      "saved_recipes",
      {"title": newTitle},
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
