import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:ppds_app/models/user_model.dart';

//=> class untuk menghandle database SQLite
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  //=> getter database, jika belum dibuat maka inisialisasi
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  //=> membuat database dan tabel user
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'app_user.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE user(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT,
            nik TEXT,
            alamat TEXT,
            nohp TEXT,
            ttl TEXT,
            agama TEXT,
            pendidikan TEXT,
            email TEXT UNIQUE,
            password TEXT
          )
        ''');
      },
    );
  }

  //=> fungsi menambahkan user ke database
  Future<int> insertUser(User user) async {
    final db = await database;
    return await db.insert('user', user.toMap());
  }

  //=> fungsi ambil user berdasarkan email
  Future<User?> getUserByEmail(String email) async {
    final db = await database;
    final maps = await db.query('user', where: 'email = ?', whereArgs: [email]);
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }
}
