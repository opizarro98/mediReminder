import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("medicines.db");
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE medicines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        person TEXT NOT NULL,
        name TEXT NOT NULL,
        dose TEXT,
        schedule TEXT
      )
    ''');
  }

  Future<int> insertMedicine(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('medicines', row);
  }

  Future<List<Map<String, dynamic>>> fetchMedicines() async {
    final db = await instance.database;
    return await db.query('medicines');
  }

  Future<int> deleteMedicine(int id) async {
    final db = await instance.database;
    return await db.delete('medicines', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateMedicine(Map<String, dynamic> row) async {
    final db = await instance.database;
    int id = row['id'];
    return await db.update('medicines', row, where: 'id = ?', whereArgs: [id]);
  }
}
