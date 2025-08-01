import 'dart:async';
import 'dart:convert';

import 'package:solid_fam_run/services/models/models.dart';
import 'package:solid_fam_run/utils/channel_scan.dart';

class ScanRepository {
  final _controller = StreamController<ScanResult>();
  Stream<ScanResult> get stream => _controller.stream;

  Future<void> startReceiver() async {
    await ChannelScan().startBroadcast();
    ChannelScan().messageStream.listen((message) {
      final scanresult = jsonDecode(message) as List<dynamic>;
      for (dynamic scandata in scanresult) {
        Map<String, dynamic> scaninfo = scandata as Map<String, dynamic>;
        _controller.sink.add(
          ScanResult(
            barcode: scaninfo['value'] as String,
            barcodetype: '',
            barcodedecoded: '',
          ),
        );
      }
    });
  }

  Future<void> stopReceiver() async {
    ChannelScan().stopBroadcast();
  }
}
