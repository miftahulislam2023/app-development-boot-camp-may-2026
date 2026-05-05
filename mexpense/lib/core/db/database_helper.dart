import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  final String _dbName = "mexpense.db";
  final String _transactionsTableName = "transactions";
  final String _idColName = "id";
  final String _typeColName = "type";
  final String _amountColName = "amount";
  final String _categoryColName = "category";
  final String _dateColName = "date";
  final String _noteColName = "note";

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if(_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }
  
  //initialize db
  Future<Database?> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      );
  }

  //create table
  Future<void> _onCreate(Database db, int version) async{
    await db.execute(
    '''
    CREATE TABLE $_transactionsTableName(
    $_idColName TEXT PRIMARY KEY,
    $_typeColName TEXT NOT NULL,
    $_amountColName REAL NOT NULL,
    $_categoryColName TEXT NOT NULL,
    $_dateColName TEXT NOT NULL,
    $_noteColName TEXT
    )
    '''
    );
  }

  //clear db for testing
  Future<void> clearDatabase() async{
    final db = await database;
    await db.delete(_transactionsTableName);
  }

  //close db
  Future<void> close() async{
    final db = await database;
    db.close();
  }

}