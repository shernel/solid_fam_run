import 'dart:async';
import 'package:flutter/services.dart';

class ChannelScan {
  static final ChannelScan _instance = ChannelScan._internal();
  factory ChannelScan() => _instance;

  final MethodChannel _platform = const MethodChannel(
    'com.example.sfr/scan',
  );
  final Map<String, StreamController<String>> controllers = {};

  late StreamController<String> _messageController;

  Stream<String> get messageStream => _messageController.stream;

  ChannelScan._internal() {
    _platform.setMethodCallHandler((MethodCall call) async {
      if (controllers.containsKey(call.method)) {
        controllers[call.method]!.add(call.arguments);
      }
    });
  }
  Future<void> startBroadcast() async {
    _messageController = StreamController<String>.broadcast();
    await createBroadcast(BroadcastReceiverImpl());
  }

  Future<void> stopBroadcast() async {
    await removeBroadcast(BroadcastReceiverImpl());
    _messageController.close();
  }

  Future<void> createBroadcast(BroadcastReceiver receiver) async {
    await _platform.invokeMethod(receiver.startkey(), receiver.toMap());
    createStream(receiver).listen((event) {
      _messageController.add(event);
    });
  }

  Stream<String> createStream(BroadcastReceiver receiver) async* {
    StreamController<String> message = StreamController<String>.broadcast();
    controllers[receiver.callbackmethod()] = message;

    yield* message.stream;
  }

  Future<void> removeBroadcast(BroadcastReceiver receiver) async {
    _platform.invokeMethod(receiver.stopkey());
    final String cb = receiver.callbackmethod();
    if (controllers.containsKey(cb)) {
      controllers[cb]!.close();
      controllers.remove(cb);
    }
  }
}

abstract class BroadcastReceiver {
  String startkey();
  String stopkey();
  String callbackmethod();
  List<String> actions();
  List<String> actionkeys();
  Map<String, String> toMap();
}

class BroadcastReceiverImpl implements BroadcastReceiver {
  @override
  String startkey() => 'startScanBroadcast';

  @override
  String stopkey() => 'stopScanBroadcast';

  @override
  String callbackmethod() => 'scancallback';

  @override
  List<String> actions() => [
    "com.smri_supplychain.scmobile.action",
    "com.example.sfr.action",
    "com.example.MY_INTENT_ACTION",
  ];

  @override
  List<String> actionkeys() => [
    "data_string",
    "com.symbol.datawedge.data_string",
  ];

  @override
  Map<String, String> toMap() => <String, String>{
    'actions': actions().join(","),
    'actionkeys': actionkeys().join(","),
  };
}
