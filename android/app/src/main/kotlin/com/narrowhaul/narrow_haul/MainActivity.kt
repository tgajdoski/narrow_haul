package com.narrowhaul.narrow_haul

import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Firebase Test Lab / Play pre-launch devices: Analytics stays off there
        // (lib/app/bootstrap.dart).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "narrow_haul/device")
            .setMethodCallHandler { call, result ->
                if (call.method == "isTestLab") {
                    val flag = try {
                        Settings.System.getString(contentResolver, "firebase.test.lab")
                    } catch (e: Exception) {
                        null
                    }
                    result.success(flag == "true")
                } else {
                    result.notImplemented()
                }
            }
    }
}
