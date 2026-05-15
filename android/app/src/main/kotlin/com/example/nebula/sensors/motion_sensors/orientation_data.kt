package com.example.nebula.sensors.motion_sensors

data class OrientationData(
  val azimuth: Float,   // compass (yaw)
  val pitch: Float,
  val roll: Float,
  val qx: Float,
  val qy: Float,
  val qz: Float,
  val qw: Float
)