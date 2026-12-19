import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../modele/endroit.dart';

class DatabaseService {
  static Database? _database;

  // Obtenir la base de données (crée la table si nécessaire)
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'endroits.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE endroits(
            id TEXT PRIMARY KEY,
            nom TEXT NOT NULL,
            image TEXT NOT NULL,
            latitude REAL,
            longitude REAL,
            adresse TEXT
          )
        ''');
      },
    );
  }

  // Insérer un endroit
  static Future<void> insererEndroit(Endroit endroit) async {
    final db = await database;
    await db.insert(
      'endroits',
      endroit.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Récupérer tous les endroits
  static Future<List<Endroit>> getEndroits() async {
    final db = await database;
    final maps = await db.query('endroits', orderBy: 'rowid DESC');
    return maps.map((map) => Endroit.fromMap(map)).toList();
  }

  // Supprimer un endroit par son id
  static Future<void> supprimerEndroit(String id) async {
    final db = await database;
    await db.delete('endroits', where: 'id = ?', whereArgs: [id]);
  }
}