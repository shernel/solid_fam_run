import 'dart:async';

import 'package:solid_fam_run/services/models/scan_record.dart';
import 'package:solid_fam_run/services/storage/scan_db.dart';
import 'package:sqflite/sqflite.dart';

class ScanStorageRepository {
  final ScanDB scanDB;
  Database db() => scanDB.getDB();

  final StreamController<ScanChangeMessage> _streamController =
      StreamController.broadcast();
  Stream<ScanChangeMessage> get stream => _streamController.stream;

  ScanStorageRepository({required this.scanDB});

  Future<ScanRecord?> findByRegistrationId(String registrationId) async {
    List<Map<String, dynamic>> maps = await db().query(
      'Registration',
      where: 'RegistrationId = ?',
      whereArgs: [registrationId],
      limit: 1
    );

    if (maps.isNotEmpty) {
      return ScanRecord.fromMap(maps.first);
    }
    return null;
  }

  Future<List<ScanRecord>> getScanRecords({
    int limit = 1000,
    int offset = 0,
  }) async {
    final List<Map<String, dynamic>> records = await db().query(
      'Registration',
      orderBy: 'ClaimedDate DESC',
      where: "ClaimedDate is not null",
      limit: limit,
      offset: offset,
    );
    return records.map((v) => ScanRecord.fromMap(v)).toList();
  }

  Future<int> setToClaimed(ScanRecord record) async {
    int response = await db().update(
      'Registration',
      {'ClaimedDate': DateTime.now().toIso8601String()},
      where: "RowID = ?",
      whereArgs: [record.rowId],
    );

    _streamController.add(ScanChangeMessage(action: 'claimed', data: record));
    return response;
  }
  

  Future<List<ScanRecord>> getRecords({
    int limit = 1000,
    int offset = 0,
  }) async {
    final List<Map<String, dynamic>> records = await db().query(
      'Registration',
      limit: limit,
      offset: offset,
    );
    return records.map((v) => ScanRecord.fromMap(v)).toList();
  }

  Future<List<ScanRecord>> finRecords({
    String? keyword
  }) async {
    if (keyword == null || keyword.isEmpty) {
      return getRecords();
    }
    final List<Map<String, dynamic>> records = await db().query(
      'Registration',
      where: "LOWER(name) like ?",
      whereArgs: ['%${keyword.toLowerCase()}%'],
    );
    return records.map((v) => ScanRecord.fromMap(v)).toList();
  }
}

class ScanChangeMessage {
  final String action;
  final dynamic data;
  ScanChangeMessage({required this.action, this.data});
}
