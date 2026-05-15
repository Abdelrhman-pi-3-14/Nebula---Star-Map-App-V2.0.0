package com.example.nebula.sensors.location_provider

import android.content.Context
import android.content.pm.PackageManager
import android.location.LocationManager
import android.util.Log
import androidx.core.content.ContextCompat
import com.google.android.gms.location.LocationServices
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlin.coroutines.resume

class LocationManagerHelper(private val context: Context) {

    private val TAG = "NebulaLocation"

    suspend fun getLocation(): LocationData? {

        val fusedClient =  LocationServices.getFusedLocationProviderClient(context)

        val hasFinePermission = ContextCompat.checkSelfPermission(
            context,
            android.Manifest.permission.ACCESS_FINE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        val hasCoarsePermission = ContextCompat.checkSelfPermission(
            context,
            android.Manifest.permission.ACCESS_COARSE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        val locationManager =
            context.getSystemService(Context.LOCATION_SERVICE) as LocationManager

        val isGpsEnabled = locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER)
        val isNetworkEnabled = locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER)

        Log.d(TAG, "Permissions -> Fine: $hasFinePermission, Coarse: $hasCoarsePermission")
        Log.d(TAG, "Providers -> GPS: $isGpsEnabled, Network: $isNetworkEnabled")

        if (!hasFinePermission && !hasCoarsePermission) {
            Log.e(TAG, "Location permission not granted")
            return null
        }

        if (!isGpsEnabled && !isNetworkEnabled) {
            Log.e(TAG, "Location services are disabled")
            return null
        }

        return suspendCancellableCoroutine { cont ->
            fusedClient.lastLocation
                .addOnSuccessListener { location ->
                    if (location != null) {
                        val data = LocationData(
                            latitude = location.latitude,
                            longitude = location.longitude
                        )
                        Log.d(TAG, "Location received -> $data")
                        if (cont.isActive) cont.resume(data)

                    } else {
                        Log.e(TAG, "Location is NULL")
                        if (cont.isActive) cont.resume(null)
                    }
                }
                .addOnFailureListener { e ->
                    Log.e(TAG, "Failed to get location: ${e.message}")
                    if (cont.isActive) cont.resume(null)
                }
        }
    }
}
