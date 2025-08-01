package com.example.solid_fam_run

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity : FlutterActivity()  {

    private lateinit var mChannelScan: MethodChannelScan

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine)

        mChannelScan = MethodChannelScan(this, flutterEngine.dartExecutor.binaryMessenger)
    }
}
