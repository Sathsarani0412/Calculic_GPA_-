import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  // ================= DATABASE INIT =================

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'gpa.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE,
            password TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE modules(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT,
            year TEXT,
            name TEXT,
            credit INTEGER,
            grade TEXT
          )
        ''');
      },
    );
  }

  // ================= AUTH =================

  static Future<bool> signup(String username, String password) async {
    final db = await database;

    final existing = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
    );

    if (existing.isNotEmpty) return false;

    await db.insert('users', {
      'username': username,
      'password': password,
    });

    return true;
  }

  static Future<bool> login(String username, String password) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );

    return result.isNotEmpty;
  }

  // ================= MODULES =================

  /// ✅ FIXED: returns bool
  static Future<bool> addModule(
    String username,
    String year,
    String name,
    int credit,
    String grade,
  ) async {
    final db = await database;

    await db.insert(
      'modules',
      {
        'username': username,
        'year': year,
        'name': name,
        'credit': credit,
        'grade': grade,
      },
    );

    return true; // ✅ VALID NOW
  }

  static Future<List<Map<String, dynamic>>> getModules(
    String username,
  ) async {
    final db = await database;

    return await db.query(
      'modules',
      where: 'username = ?',
      whereArgs: [username],
      orderBy: 'id DESC',
    );
  }

  static Future<void> deleteModule(int id) async {
    final db = await database;

    await db.delete(
      'modules',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
