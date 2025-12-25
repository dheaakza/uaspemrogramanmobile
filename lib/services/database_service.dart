import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/kemeja.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('kemeja.db');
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
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';
    const intType = 'INTEGER NOT NULL';

    // Table untuk Kemeja Custom (yang ditambahkan user)
    await db.execute('''
      CREATE TABLE kemeja (
        id $idType,
        nama $textType,
        deskripsi $textType,
        harga $realType,
        gambar $textType,
        ukuran $textType,
        bahan $textType,
        warna $textType,
        kategori $textType,
        isFromApi $intType
      )
    ''');

    // Table untuk Favorites
    await db.execute('''
      CREATE TABLE favorites (
        id $idType,
        nama $textType,
        deskripsi $textType,
        harga $realType,
        gambar $textType,
        ukuran $textType,
        bahan $textType,
        warna $textType,
        kategori $textType,
        isFromApi $intType
      )
    ''');
  }

  // ===== KEMEJA CRUD =====

  Future<int> createKemeja(Kemeja kemeja) async {
    final db = await database;
    return await db.insert('kemeja', kemeja.toMap());
  }

  Future<List<Kemeja>> getAllKemeja() async {
    final db = await database;
    final result = await db.query('kemeja', orderBy: 'id DESC');
    return result.map((json) => Kemeja.fromMap(json)).toList();
  }

  Future<int> updateKemeja(Kemeja kemeja) async {
    final db = await database;
    return await db.update(
      'kemeja',
      kemeja.toMap(),
      where: 'id = ?',
      whereArgs: [kemeja.id],
    );
  }

  Future<int> deleteKemeja(int id) async {
    final db = await database;
    return await db.delete(
      'kemeja',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ===== FAVORITES CRUD =====

  Future<int> addToFavorites(Kemeja kemeja) async {
    final db = await database;
    return await db.insert('favorites', kemeja.toMap());
  }

  Future<List<Kemeja>> getAllFavorites() async {
    final db = await database;
    final result = await db.query('favorites', orderBy: 'id DESC');
    return result.map((json) => Kemeja.fromMap(json)).toList();
  }

  Future<bool> isFavorite(int? id) async {
    if (id == null) return false;
    final db = await database;
    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }

  Future<int> removeFromFavorites(int id) async {
    final db = await database;
    return await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}