package com.example.nebula.sensors.motion_sensors

import android.content.Context
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.util.Log
import kotlin.math.sqrt

class OrientationManager(
    context: Context,
    private val onUpdate: (OrientationData) -> Unit
) : SensorEventListener {

    private val sensorManager =
        context.getSystemService(Context.SENSOR_SERVICE) as SensorManager

    private val rotationSensor =
        sensorManager.getDefaultSensor(Sensor.TYPE_ROTATION_VECTOR)

    private var lastQuaternion = FloatArray(4)
    private var isFirst = true

    companion object {
        private const val TAG = "NebulaOrientation"
    }

    fun start() {
        rotationSensor?.also {
            sensorManager.registerListener(
                this,
                it,
                SensorManager.SENSOR_DELAY_GAME
            )
        }
    }

    fun stop() {
        sensorManager.unregisterListener(this)
    }

    override fun onSensorChanged(event: SensorEvent) {
        if (event.sensor.type != Sensor.TYPE_ROTATION_VECTOR) return

        val rotationMatrix = FloatArray(9)
        SensorManager.getRotationMatrixFromVector(rotationMatrix, event.values)

        val orientation = FloatArray(3)
        SensorManager.getOrientation(rotationMatrix, orientation)

        val azimuth = Math.toDegrees(orientation[0].toDouble()).toFloat()
        val pitch = Math.toDegrees(orientation[1].toDouble()).toFloat()
        val roll = Math.toDegrees(orientation[2].toDouble()).toFloat()

        val rawQ = FloatArray(4)
        SensorManager.getQuaternionFromVector(rawQ, event.values)

        val norm = sqrt(
            rawQ[0]*rawQ[0] +
                    rawQ[1]*rawQ[1] +
                    rawQ[2]*rawQ[2] +
                    rawQ[3]*rawQ[3]
        )

        val normalizedQ = FloatArray(4) {
            rawQ[it] / norm
        }

        val smoothQ = smoothQuaternion(normalizedQ, 0.15f)

        val data = OrientationData(
            azimuth,
            pitch,
            roll,
            smoothQ[1], // x
            smoothQ[2], // y
            smoothQ[3], // z
            smoothQ[0]  // w
        )

        Log.d(TAG, "Orientation: $data")

        onUpdate(data)
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}

    private fun smoothQuaternion(newQ: FloatArray, alpha: Float): FloatArray {
        if (isFirst) {
            lastQuaternion = newQ.copyOf()
            isFirst = false
            return newQ
        }

        val smoothed = FloatArray(4)

        for (i in 0..3) {
            smoothed[i] = lastQuaternion[i] + alpha * (newQ[i] - lastQuaternion[i])
        }

        lastQuaternion = smoothed
        return smoothed
    }






}