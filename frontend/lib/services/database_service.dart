import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/item_model.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();
  static Database? _database;

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'checkiva.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE items (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT DEFAULT '',
            is_completed INTEGER NOT NULL DEFAULT 0,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<List<CheckivaItem>> getAllItems() async {
    final db = await database;
    final rows = await db.query('items', orderBy: 'id DESC');
    return rows.map(CheckivaItem.fromJson).toList();
  }

  Future<int> insertItem(CheckivaItem item) async {
    final db = await database;
    return db.insert('items', item.toDbMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<int> deleteItem(int id) async {
    final db = await database;
    return db.delete('items', where: 'id = ?', whereArgs: [id]);
  }
}
