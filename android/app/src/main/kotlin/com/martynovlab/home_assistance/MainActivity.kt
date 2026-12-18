package com.martynovlab.home_assistance

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val discovery = StationDiscovery(applicationContext)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, DISCOVERY_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "discover" -> {
                        val timeout = call.argument<Int>("timeoutMs") ?: DEFAULT_TIMEOUT_MS
                        discovery.discover(timeout.toLong()) { address -> result.success(address) }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private companion object {
        const val DISCOVERY_CHANNEL = "home_assistance/discovery"
        const val DEFAULT_TIMEOUT_MS = 5000
    }
}
