import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'turizm_rehberi.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE visits(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        placeId TEXT UNIQUE,
        dateVisited TEXT
      )
    ''');
  }

  Future<int> insertVisit(String placeId) async {
    final db = await database;
    try {
      return await db.insert('visits', {
        'placeId': placeId,
        'dateVisited': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e) {
      // Ignore if already exists or other error, though replace should handle it
      return 0;
    }
  }

  Future<int> deleteVisit(String placeId) async {
    final db = await database;
    return await db.delete(
      'visits',
      where: 'placeId = ?',
      whereArgs: [placeId],
    );
  }

  Future<bool> isVisited(String placeId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'visits',
      where: 'placeId = ?',
      whereArgs: [placeId],
    );
    return maps.isNotEmpty;
  }

  Future<List<String>> getVisitedPlaceIds() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('visits');
    return List.generate(maps.length, (i) {
      return maps[i]['placeId'] as String;
    });
  }
}
