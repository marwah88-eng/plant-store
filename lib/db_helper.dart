import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    String dbPath = await getDatabasesPath();

    String path = join(dbPath, 'plants_app_v2.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {


        await db.execute('''
          CREATE TABLE cart (
            name TEXT PRIMARY KEY,
            image TEXT,
            description TEXT,
            price REAL,
            quantity INTEGER
          )
        ''');


        await db.execute('''
          CREATE TABLE users (
            email TEXT PRIMARY KEY,
            password TEXT
          )
        ''');


        await db.insert('users', {
          'email': 'admin@gmail.com',
          'password': '12345678',
        });
      },
    );
  }

  // ===========================================================

  static Future<bool> registerUser(String email, String password) async {
    final db = await database;
    try {
      await db.insert(
        'users',
        {'email': email.trim(), 'password': password.trim()},
        conflictAlgorithm: ConflictAlgorithm.fail,
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> loginUser(String email, String password) async {
    final db = await database;
    List<Map<String, dynamic>> result = await db.query('users',
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim(), password.trim()],
    );
    return result.isNotEmpty;
  }

  // =======================================================

  static Future<void> insertCartItem(Map<String, dynamic> item) async {
    final db = await database;
    await db.insert('cart', item,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<Map<String, dynamic>>> getCartItems() async {
    final db = await database;
    return await db.query('cart');
  }

  static Future<void> updateQuantity(String name, int quantity) async {
    final db = await database;
    await db.update('cart', {'quantity': quantity},
        where: 'name = ?',
        whereArgs: [name]);
  }

  static Future<void> deleteCartItem(String name) async {
    final db = await database;
    await db.delete('cart',
        where: 'name = ?',
        whereArgs: [name]);
  }

  static Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart');
  }
}