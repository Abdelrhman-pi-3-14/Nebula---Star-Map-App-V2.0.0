package com.example.nebula

import android.Manifest
import android.content.pm.PackageManager
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import com.example.nebula.sensors.location_provider.LocationManagerHelper
import com.example.nebula.sensors.motion_sensors.OrientationManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.GlobalScope
import kotlinx.coroutines.launch

class MainActivity : FlutterActivity() {
    private val LOCATION_CHANNEL = "nebula/location"
    private val ORIENTATION_CHANNEL = "nebula/orientation"
    private lateinit var locationHelper: LocationManagerHelper
    private var orientationManager: OrientationManager? = null
    private var orientationSink: EventChannel.EventSink? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        Log.d("MainActivity", "✅ configureFlutterEngine called")

        locationHelper = LocationManagerHelper(applicationContext)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, LOCATION_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "getLocation") {
                    handleGetLocation(result)
                } else {
                    result.notImplemented()
                }
            }

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, ORIENTATION_CHANNEL)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    orientationSink = events
                    orientationManager = OrientationManager(applicationContext) { data ->
                        orientationSink?.success(mapOf(
                            "azimuth" to data.azimuth,
                            "pitch" to data.pitch,
                            "roll" to data.roll,
                            "qx" to data.qx,
                            "qy" to data.qy,
                            "qz" to data.qz,
                            "qw" to data.qw
                        ))
                    }
                    orientationManager?.start()
                    Log.d("Orientation", "Stream started")
                }

                override fun onCancel(arguments: Any?) {
                    orientationManager?.stop()
                    orientationManager = null
                    orientationSink = null
                    Log.d("Orientation", "Stream stopped")
                }
            })
    }

    private fun handleGetLocation(result: MethodChannel.Result) {
        if (!hasLocationPermission()) {
            ActivityCompat.requestPermissions(this, arrayOf(Manifest.permission.ACCESS_FINE_LOCATION), 1001)
            result.error("PERMISSION_DENIED", "Location permission not granted", null)
            return
        }
        GlobalScope.launch(Dispatchers.Main) {
            val location = locationHelper.getLocation()
            if (location != null) {
                result.success(mapOf("latitude" to location.latitude, "longitude" to location.longitude))
            } else {
                result.error("NO_LOCATION", "Could not get location", null)
            }
        }
    }

    private fun hasLocationPermission() = ContextCompat.checkSelfPermission(
        this, Manifest.permission.ACCESS_FINE_LOCATION
    ) == PackageManager.PERMISSION_GRANTED
}