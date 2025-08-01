import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:solid_fam_run/services/storage/scan_db.dart';
import 'package:solid_fam_run/utils/channel_scan.dart';
import 'package:solid_fam_run/utils/storage_manager.dart';

class AppVariables {
  static late AndroidDeviceInfo androidinfo;
  
  static Directory? appStorage;
  static Directory? externalStorage;
  // static late DataDB dataDbInstance;
  static late ScanDB scanDbInstance;

  static Future<void> init() async {
    
    androidinfo = await DeviceInfoPlugin().androidInfo;

    await StorageManager().init();
    externalStorage = await StorageManager().externalRootDirectory();    
    scanDbInstance = ScanDB(dir: externalStorage!);
    await scanDbInstance.init();
    
    
    ChannelScan();

  }
}