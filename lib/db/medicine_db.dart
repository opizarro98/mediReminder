import 'package:myapp/modelo/Medicine.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class MedicineDB {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'medicines.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE medicines(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            strength TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertMedicine(Medicine medicine) async {
    final dbClient = await db;
    return await dbClient.insert("medicines", medicine as Map<String, Object?>);
  }

  Future<List<Medicine>> getMedicines() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query("medicines");
    return List.generate(maps.length, (i) => Medicine.fromJson(maps[i]));
  }
}
