import 'dart:io';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class ScanDB {
  
  final Directory dir;
  final String _dbname = "FunRun.db";
  late Database _instance;

  ScanDB({required this.dir});
  
  Future<void> init() async {
    _instance = await createOrConnect();
  }
  
  Database getDB() => _instance;

  Future<Database> createOrConnect() async {
    bool exists = await File('${dir.path}/$_dbname').exists();

    Database db = await openDatabase(join(dir.path, _dbname));
    if (!exists) {
      await db.execute(
        'CREATE TABLE Registration (RowID INTEGER PRIMARY KEY AUTOINCREMENT, RegistrationID TEXT, BibbNo TEXT, Name TEXT, Email TEXT, Gender TEXT, Age INTEGER, Phone TEXT, ShirtSize INTEGER, Category TEXT, Department TEXT, Ministry TEXT, Amount NUMERIC DEFAULT 0, PaymentStatus TEXT, ClaimedStatus TEXT, ClaimedDate TEXT)'
      );
    }

    return db;
  }

  Future<void> delete() async {
    File dbpath = File('${dir.path}/$_dbname');
    if(await dbpath.exists()) {
      await deleteDatabase(join(dir.path, _dbname));
    }
  }
}