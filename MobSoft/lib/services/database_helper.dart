import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Singleton yapı
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  static Database? _db;

  DatabaseHelper._internal();

  // Veritabanı örneğini döner
  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  // Veritabanını başlatır ve tabloyu oluşturur
  Future<Database> initDb() async {
    final path = join(await getDatabasesPath(), 'my_app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS kullanici_profili (
            uid TEXT PRIMARY KEY,
            yas INTEGER,
            okul TEXT,
            sehir TEXT,
            hakkinda TEXT,
            guncellendi_at TEXT
          )
        ''');
      },
    );
  }

  // Yeni profil ekler veya var olanı günceller
  Future<void> insertOrUpdateProfil(Map<String, dynamic> data) async {
    final dbClient = await db;
    await dbClient.insert(
      'kullanici_profili',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // UID’ye göre kullanıcı profilini getirir
  Future<Map<String, dynamic>?> getProfil(String uid) async {
    final dbClient = await db;
    final result = await dbClient.query(
      'kullanici_profili',
      where: 'uid = ?',
      whereArgs: [uid],
    );
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }
}
