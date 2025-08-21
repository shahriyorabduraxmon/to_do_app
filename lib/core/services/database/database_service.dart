import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:to_do_app/core/services/database/model/task_model.dart';

class DatabaseService {
  static Database? _db;

  static const String _tableName = "tasks";

  /// Init database
  static Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, "app_database.db");

    return await openDatabase(
      path,
      version: 1,
        onCreate: (db, version) async {
          await db.execute('''
    CREATE TABLE $_tableName (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT,
      description TEXT,
      create_at TEXT,
      status INTEGER
    )
  ''');
        }
    );
  }

  /// 1. Listga qo‘shish
  static Future<int> insertTask(TaskModel task) async {
    final db = await database;
    return await db.insert(
      _tableName,
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// 2. Listni to‘liq o‘qish
  static Future<List<TaskModel>> getAllTasks() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_tableName);
    return maps.map((e) => TaskModel.fromMap(e)).toList();
  }

  /// 3. Modelni o‘chirish (id bo‘yicha)
  static Future<int> deleteTask(int id) async {
    final db = await database;
    return await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// 4. Bitta itemni yangilash (agar kerak bo‘lsa)
  static Future<int> updateTask(TaskModel task) async {
    final db = await database;
    return await db.update(
      _tableName,
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }
}
