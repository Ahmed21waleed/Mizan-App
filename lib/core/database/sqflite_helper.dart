import 'package:mizan_app/models/table_model.dart';
import 'package:mizan_app/models/user_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqfliteHelper {
  static initialize() async {
    final String dataPath = await getDatabasesPath();
    final String path = join(dataPath, 'mizan.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
      CREATE TABLE user (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        salary REAL NOT NULL,
        bankBalance REAL NOT NULL,
        country TEXT NOT NULL
      )
    ''');

        await db.execute('''
      CREATE TABLE installments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        amount REAL NOT NULL,
        date TEXT NOT NULL,
        note TEXT
      )
    ''');
      },
    );
  }

  static Future<Database> getDataBase() async {
    Database? database;
    database ??= await initialize();
    return database!;
  }

  static Future<void> insertUser(UserModel user) async {
    Database db = await getDataBase();
    Batch batch = db.batch();
    batch.insert('user', user.toMap());
    batch.commit();
  }

  static Future<void> updateUser(UserModel user) async {
    Database db = await getDataBase();
    Batch batch = db.batch();
    batch.update('user', user.toMap(), where: 'id = ?', whereArgs: [user.id]);
    batch.commit();
  }

  static deleteUser() async {
    Database db = await getDataBase();
    Batch batch = db.batch();
    batch.delete('user');
    batch.commit();
  }

  static loadUser() async {
    Database db = await getDataBase();
    List<Map<String, dynamic>> userData = await db.query('user');
    for (var item in userData) {
      return UserModel(
        id: item['id'],
        name: item['name'],
        email: item['email'],
        country: item['country'],
        bankBalance: item['bankBalance'],
        salary: item['salary'],
      );
    }
  }

  static Future<void> insertTable(TableModel table) async {
    Database db = await getDataBase();
    Batch batch = db.batch();
    batch.insert('installments', table.toMap());
    batch.commit();
  }

  static Future<void> deleteTable() async {
    Database db = await getDataBase();
    Batch batch = db.batch();
    batch.delete('installments');
    batch.commit();
  }

  static Future<List<TableModel>> loadTable() async {
    Database db = await getDataBase();
    List tableData = await db.query('installments');
    List<TableModel> tableList = [];

    for (var item in tableData) {
      tableList.add(
        TableModel(
          id: item['id'],
          note: item['note'],
          date: item['date'],
          amount: item['amount'],
        ),
      );
    }

    return tableList;
  }
}
