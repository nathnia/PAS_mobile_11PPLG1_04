import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class BookmarkDb {
  static final BookmarkDb instance = BookmarkDb._init();
  static Database? _database;

  BookmarkDb._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bookmarks.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bookmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
      )
    ''');
  }

  Future<int> addBookmark(Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert('bookmarks', data);
  }

  Future<int> removeBookmark(String bookKey) async {
    final db = await instance.database;
    return await db.delete('bookmarks', where: 'bookKey = ?', whereArgs: [bookKey]);
  }

  Future<List<Map<String, dynamic>>> getBookmarks() async {
    final db = await instance.database;
    return await db.query('bookmarks');
  }
}
