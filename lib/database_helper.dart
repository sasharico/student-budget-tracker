import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final _databaseName = "Categories.db";
  static final _databaseVersion = 1;

  static final table = 'categories';
  static final columnId = '_id';
  static final columnName = 'name';

  // Singleton pattern
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(path, version: _databaseVersion, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $table (
        $columnId INTEGER PRIMARY KEY,
        $columnName TEXT NOT NULL
      )
    ''');
  }

  // Insert a new category into the database
  Future<int> addCategory(String category) async {
    Database db = await instance.database;
    Map<String, dynamic> row = {columnName: category};
    return await db.insert(table, row);
  }

  // Get all categories from the database
  Future<List<String>> getCategories() async {
    Database db = await instance.database;
    var result = await db.query(table);
    return result.map((row) => row[columnName] as String).toList();
  }
}
