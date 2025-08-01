package com.example.solid_fam_run

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import androidx.core.content.ContextCompat
import com.google.gson.Gson
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel


class MethodChannelScan(
    private val context: Context,
    private val binaryMessenger: BinaryMessenger
) {
    companion object {
        const val CHANNEL = "com.example.sfr/scan"
    }
    private var myReceiver: MyBroadcastReceiver? = null

    init {

        MethodChannel(binaryMessenger, CHANNEL).setMethodCallHandler { call: MethodCall, result: MethodChannel.Result ->
            when (call.method) {
                "startScanBroadcast" -> {
                    val actionsString = call.argument<String>("actions")
                    val actionkeysString = call.argument<String>("actionkeys")
                    if (actionsString != null && actionkeysString != null) {
                        val actions = actionsString.split(",").map { it.trim() }.filter { it.isNotEmpty() }
                        val actionkeys = actionkeysString.split(",")
                        if (register(actions, actionkeys)) {
                            result.success(true)
                        }
                    } else {
                        result.error("INVALID_ARGS", "Actions string is null", null)
                    }
                }
                "stopScanBroadcast" -> {
                    result.success(unregister())
                }
            }
        }

    }

    fun register(actions: List<String>, barcodeKeys: List<String>): Boolean {
        if (myReceiver != null) {
            return false
        }

        val intentFilter = IntentFilter()
        for (action in actions) {
            intentFilter.addAction(action)
        }

        myReceiver = MyBroadcastReceiver(actions, barcodeKeys)

        try {
            ContextCompat.registerReceiver(
                context,
                myReceiver!!,
                intentFilter,
                ContextCompat.RECEIVER_EXPORTED
            )
            return true
        } catch (e: Exception) {
            myReceiver = null
            return false
        }

    }

    fun unregister(): Boolean {
        if (myReceiver == null) {
            return false
        }

        try {
            context.unregisterReceiver(myReceiver!!)
            myReceiver = null
            return true
        } catch (e: IllegalArgumentException) {
            myReceiver = null
            return false
        }
    }

    data class BarcodeIntent(
        val action: String,
        val actionkey: String,
        val value: String,
    )

    private inner class MyBroadcastReceiver(
        private val barcodeActions: List<String>,
        private val barcodeKeys: List<String>
    ) : BroadcastReceiver() {

        override fun onReceive(context: Context?, intent: Intent?) {

            if (intent?.action in barcodeActions) {
                val listBarcodeIntent = mutableListOf<BarcodeIntent>()

                for (key in barcodeKeys) {
                    val value = intent?.getStringExtra(key) ?: continue
                    val action = intent.action ?: "unknown_action"

                    listBarcodeIntent.add(
                        BarcodeIntent(action = action, actionkey=key, value = value)
                    )
                }

                if (listBarcodeIntent.isNotEmpty()) {
                    val barcodejson = Gson().toJson(listBarcodeIntent)
                    val channel = MethodChannel(binaryMessenger, CHANNEL)
                    channel.invokeMethod("scancallback", barcodejson)
                } else {
//                Log.d("BarcodeReceiver", "No barcode data found in the intent.")
                }
            }
        }
    }
}