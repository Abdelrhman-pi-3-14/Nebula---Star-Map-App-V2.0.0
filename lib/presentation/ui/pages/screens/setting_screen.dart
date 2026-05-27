// presentation/ui/pages/screens/setting_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nebula/business_logic/cubit/settings_cubit/settings_cubit.dart';
import 'package:nebula/data/local/shared_prefrences/shared_prefrences.dart';
import 'package:nebula/helpers/on_tap_helper.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:nebula/data/services/local/sensors/location_service.dart';
import 'package:nebula/data/services/local/sensors/oreintation_service.dart';
import 'package:nebula/data/services/local/sounds/sound_services.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  // User settings
  late String _username;
  bool _soundEnabled = true;

  // Location data
  String _locationText = 'Lat: --, Lng: --';
  double _lastLat = 0.0;
  double _lastLng = 0.0;
  bool _isLoadingLocation = false;
  final LocationServices _locationService = LocationServices();

  // Timer and time
  int _elapsedSeconds = 0;
  String _siderealTime = '--:--:--';
  Timer? _timer;

  final TextEditingController _usernameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedSeconds++;
        _siderealTime = _computeSiderealTime();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _usernameController.dispose();
    super.dispose();
  }

  // ---------- Load from UserSharedPrefs ----------
  Future<void> _loadSettings() async {
    _username = UserSharedPrefs.userName ?? 'Aboelhassan';
    _soundEnabled = UserSharedPrefs.hasSound;
    SoundManager.isSoundEnabled = _soundEnabled;

    final latStr = UserSharedPrefs.latitude;
    final lngStr = UserSharedPrefs.longitude;
    if (latStr != null && lngStr != null) {
      _lastLat = double.tryParse(latStr) ?? 0.0;
      _lastLng = double.tryParse(lngStr) ?? 0.0;
      if (_lastLat != 0.0 && _lastLng != 0.0) {
        _locationText = 'Lat: ${_lastLat.toStringAsFixed(4)}°, Lng: ${_lastLng.toStringAsFixed(4)}°';
      }
    }
    _usernameController.text = _username;
    setState(() {});
  }

  // ---------- Save via UserSharedPrefs ----------
  Future<void> _saveUsername(String name) async {
    await UserSharedPrefs.updateName(name);
  }

  Future<void> _saveSoundEnabled(bool enabled) async {
    await UserSharedPrefs.updateHasSound(enabled);
    SoundManager.isSoundEnabled = enabled;
  }

  Future<void> _saveLastLocation(double lat, double lng) async {
    await UserSharedPrefs.updateLatitude(lat.toString());
    await UserSharedPrefs.updateLongitude(lng.toString());
  }

  // ---------- Sidereal Time (unchanged) ----------
  String _computeSiderealTime() {
    if (_lastLng == 0.0) return '--:--:--';
    final now = DateTime.now().toUtc();
    final jd = _julianDate(now);
    final t = (jd - 2451545.0) / 36525.0;
    double gmstDeg = 280.46061837 + 360.98564736629 * (jd - 2451545.0) +
        0.000387933 * t * t - t * t * t / 38710000.0;
    gmstDeg %= 360.0;
    double lstDeg = (gmstDeg + _lastLng) % 360.0;
    double lstHours = lstDeg / 15.0;
    int h = lstHours.floor();
    int m = ((lstHours - h) * 60).floor();
    double s = (((lstHours - h) * 60) - m) * 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toStringAsFixed(0).padLeft(2, '0')}';
  }

  double _julianDate(DateTime date) {
    int y = date.year;
    int m = date.month;
    double d = date.day + date.hour / 24.0 + date.minute / 1440.0 + date.second / 86400.0;
    if (m <= 2) {
      y--;
      m += 12;
    }
    double a = (y / 100).floorToDouble();
    double b = 2 - a + (a / 4).floor();
    return (365.25 * (y + 4716)).floor() + (30.6001 * (m + 1)).floor() + d + b - 1524.5;
  }

  // ---------- Location with GPS dialog (unchanged) ----------
  Future<void> _getLocationWithRetry() async {
    if (_isLoadingLocation) return;
    setState(() => _isLoadingLocation = true);

    if (!await Permission.location.serviceStatus.isEnabled) {
      final bool? retry = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: const Text('GPS Required'),
          content: const Text('Please enable GPS from your device settings to get your location.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
      setState(() => _isLoadingLocation = false);
      if (retry != true) return;
      return _getLocationWithRetry();
    }

    try {
      final coords = await _locationService.getCurrentLocation();
      if (coords != null && coords['latitude'] != 0.0 && coords['longitude'] != 0.0) {
        final lat = coords['latitude']!;
        final lng = coords['longitude']!;
        setState(() {
          _lastLat = lat;
          _lastLng = lng;
          _locationText = 'Lat: ${lat.toStringAsFixed(4)}°, Lng: ${lng.toStringAsFixed(4)}°';
          _isLoadingLocation = false;
        });
        await _saveLastLocation(lat, lng);
      } else {
        throw Exception('Invalid location data');
      }
    } catch (e) {
      setState(() => _isLoadingLocation = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not get location. Please enable GPS and try again.')),
        );
      }
    }
  }

  void _editUsername() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Change Username'),
        content: TextField(
          controller: _usernameController,
          decoration: const InputDecoration(hintText: 'Enter new username'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final newName = _usernameController.text.trim();
              if (newName.isNotEmpty) {
                setState(() => _username = newName);
                context.read<SettingsCubit>().updateName(newName);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => OnTapHelper.onTap(() => Navigator.pop(context)),
        ),
        title: const Text('Settings', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/backgrounds/about_background.jpg', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.30)),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),
                  // Username row
                  Row(
                    children: [
                      Expanded(
                        child: Text('Username: $_username', style: const TextStyle(color: Colors.white70, fontSize: 18)),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white70),
                        onPressed: _editUsername,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Sound toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Click Sound', style: TextStyle(color: Colors.white70, fontSize: 18)),
                      Switch(
                        value: _soundEnabled,
                        onChanged: (value) async {
                          setState(() => _soundEnabled = value);
                          context.read<SettingsCubit>().updateHasSound(value);
                          SoundManager.isSoundEnabled = value;
                        },
                        activeColor: Colors.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Text('User Last Location', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(_locationText, style: const TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _isLoadingLocation ? null : _getLocationWithRetry,
                    icon: _isLoadingLocation
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.refresh),
                    label: Text(_isLoadingLocation ? 'Getting location...' : 'Update Location'),
                  ),
                  const SizedBox(height: 40),
                  // Timer and Sidereal Time
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Elapsed Time: $_elapsedSeconds s', style: const TextStyle(color: Colors.white, fontSize: 16)),
                        const SizedBox(height: 8),
                        Text('Local Sidereal Time: $_siderealTime', style: const TextStyle(color: Colors.white, fontSize: 16)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Orientation sensor display
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                    child: StreamBuilder<OrientationData>(
                      stream: OrientationService.orientationStream,
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Text('Move your device to see orientation data', style: TextStyle(color: Colors.white70));
                        }
                        final data = snapshot.data!;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Azimuth: ${data.azimuth.toStringAsFixed(1)}°', style: const TextStyle(color: Colors.white)),
                            Text('Pitch: ${data.pitch.toStringAsFixed(1)}°', style: const TextStyle(color: Colors.white)),
                            Text('Roll: ${data.roll.toStringAsFixed(1)}°', style: const TextStyle(color: Colors.white)),
                            const SizedBox(height: 8),
                            Text('Quaternion: x=${data.qx.toStringAsFixed(2)}, y=${data.qy.toStringAsFixed(2)}, z=${data.qz.toStringAsFixed(2)}, w=${data.qw.toStringAsFixed(2)}',
                                 style: const TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}