import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:solid_fam_run/utils/app_variables.dart';

class StorageManager {
  static final StorageManager _instance = StorageManager._internal();
  factory StorageManager() => _instance;
  StorageManager._internal();

  // todo: fix static value
  final String _defaultexternal =
      "/storage/emulated/0/SolidFamRun";

  Future<void> init() async {
    if (!(await _requestPermission())) {
      throw Exception("Unable to find SolidFamRun Directory");
    }
  }

  Future<Directory> externalRootDirectory() async {
    return Directory(_defaultexternal);
  }

  Future<Directory?> externalDirectory() async {
    return await getExternalStorageDirectory();
  }

  Future<bool> _requestPermission() async {
    final Permission permission = AppVariables.androidinfo.version.sdkInt >= 30
        ? Permission.manageExternalStorage // Android 11+ (API 30+)
        : Permission.storage;

    if (await permission.isGranted) {
      return true;
    } else {
      final result = await permission.request();
      if (result == PermissionStatus.granted) {
        bool exists = await File(_defaultexternal).exists();
        if (!exists) {
          Directory(_defaultexternal).create(recursive: true);
        }
        return true;
      }
      return false;
    }
  }
}
