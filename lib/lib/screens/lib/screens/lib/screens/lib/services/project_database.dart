
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ProjectDatabase {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'hollywood_projects.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE projects (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            story TEXT NOT NULL,
            mode TEXT NOT NULL,
            length TEXT NOT NULL,
            quality TEXT NOT NULL,
            ratio TEXT NOT NULL,
            createdAt TEXT NOT NULL
          )
        ''');
      },
    );

    return _database!;
  }

  static Future<int> saveProject({
    required String title,
    required String story,
    required String mode,
    required String length,
    required String quality,
    required String ratio,
  }) async {
    final db = await database;

    return db.insert('projects', {
      'title': title,
      'story': story,
      'mode': mode,
      'length': length,
      'quality': quality,
      'ratio': ratio,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  static Future<List<Map<String, dynamic>>> getProjects() async {
    final db = await database;
    return db.query('projects', orderBy: 'id DESC');
  }

  static Future<int> deleteProject(int id) async {
    final db = await database;
    return db.delete(
      'projects',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
