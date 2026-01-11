import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/task.dart';

class DbService {
  static Database? _db;

  static Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  static Future<int> getActiveTasksCount() async {
    final database = await db;
    final res = await database.rawQuery(
        'SELECT COUNT(*) AS cnt FROM tasks WHERE finished = 0;');
    return Sqflite.firstIntValue(res) ?? 0;
  }

  static Future<int> getClosedTasksCount() async {
    final database = await db;
    final res = await database.rawQuery(
        'SELECT COUNT(*) AS cnt FROM tasks WHERE finished = 1;');
    return Sqflite.firstIntValue(res) ?? 0;
  }

  static Future<int> getAllTasksCount() async {
    final database = await db;
    final res = await database.rawQuery(
        'SELECT COUNT(*) AS cnt FROM tasks;');
    return Sqflite.firstIntValue(res) ?? 0;
  }

  static Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'todo_app.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE tasks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            subtitle TEXT NOT NULL,
            icon_code INTEGER NOT NULL,
            accent_color INTEGER NOT NULL,
            finished INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
  }

  // CREATE
  static Future<int> insertTask(Task task) async {
    final database = await db;
    return database.insert('tasks', task.toMap());
  }

  // READ (list)
  static Future<List<Task>> getTasks() async {
    final database = await db;
    final rows = await database.query('tasks', orderBy: 'id DESC');
    return rows.map(Task.fromMap).toList();
  }

  // READ (single)
  static Future<Task?> getTaskById(int id) async {
    final database = await db;
    final res = await database.query(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (res.isEmpty) return null;
    return Task.fromMap(res.first);
  }

  // UPDATE (whole task)
  static Future<int> updateTask(Task task) async {
    if (task.id == null) {
      throw ArgumentError('Task.id cannot be null for update');
    }

    final database = await db;
    return database.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  // UPDATE (finished flag)
  static Future<int> setFinished({required int id, required bool finished}) async {
    final database = await db;
    return database.update(
      'tasks',
      {'finished': finished ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE
  static Future<int> deleteTask(int id) async {
    final database = await db;
    return database.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
