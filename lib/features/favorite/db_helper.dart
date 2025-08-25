import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:recipies/services/recipie_model.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'favorites.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorites(
        title TEXT PRIMARY KEY,
        imageUrl TEXT,
        summary TEXT,
        ingredients TEXT,
        readyInMinutes INTEGER
      )
    ''');
  }

  Future<void> insertFavorite(RecipieModel recipe) async {
    final db = await database;
    await db.insert('favorites', {
      'title': recipe.title,
      'imageUrl': recipe.imageUrl,
      'summary': recipe.summary,
      'ingredients': recipe.ingredients.join(', '),
      'readyInMinutes': recipe.readyInMinutes,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<RecipieModel>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites');
    return List.generate(maps.length, (i) {
      return RecipieModel(
        title: maps[i]['title'],
        imageUrl: maps[i]['imageUrl'],
        summary: maps[i]['summary'],
        ingredients: maps[i]['ingredients'].split(', '),
        readyInMinutes: maps[i]['readyInMinutes'],
      );
    });
  }

  Future<void> deleteFavorite(String title) async {
    final db = await database;
    await db.delete('favorites', where: 'title = ?', whereArgs: [title]);
  }

  Future<bool> isFavorite(String title) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      where: 'title = ?',
      whereArgs: [title],
    );
    return maps.isNotEmpty;
  }
}
