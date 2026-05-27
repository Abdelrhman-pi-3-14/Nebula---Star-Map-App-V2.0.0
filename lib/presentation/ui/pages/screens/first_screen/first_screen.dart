// presentation/ui/pages/screens/first_screen/first_screen.dart

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:nebula/data/local/shared_prefrences/shared_prefrences.dart';
import 'package:nebula/data/services/local/sensors/location_service.dart';

import 'package:nebula/helpers/on_tap_helper.dart';
import 'package:nebula/presentation/navigation/app_routes.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final TextEditingController _nameController =
      TextEditingController();

  final LocationServices _locationService =
      LocationServices();

  bool _isFirstLaunch = true;
  bool _loading = true;
  bool _isLoadingLocation = false;

  String? _savedName;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

 

  Future<void> _loadUserData() async {
    final savedName = UserSharedPrefs.userName;

    _savedName = savedName;

    _isFirstLaunch =
        savedName == null || savedName.isEmpty;

    if (savedName != null) {
      _nameController.text = savedName;
    }

    setState(() {
      _loading = false;
    });
  }

  // =========================
  // SAVE USER NAME
  // =========================

  Future<void> _saveUsername(String name) async {
    await UserSharedPrefs.updateName(name);
  }

  // =========================
  // SAVE LOCATION
  // =========================

  Future<void> _saveLocation(
    double lat,
    double lng,
  ) async {
    await UserSharedPrefs.updateLatitude(
      lat.toString(),
    );

    await UserSharedPrefs.updateLongitude(
      lng.toString(),
    );
  }

  // =========================
  // GET LOCATION WITH RETRY
  // =========================

  Future<void> _getLocationWithRetry() async {
    if (_isLoadingLocation) return;

    setState(() {
      _isLoadingLocation = true;
    });

    // GPS disabled

    if (!await Permission.location.serviceStatus
        .isEnabled) {
      final bool? retry = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: const Text('GPS Required'),
          content: const Text(
            'Please enable GPS from your device settings.',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(ctx, true),
              child: const Text('Retry'),
            ),
          ],
        ),
      );

      setState(() {
        _isLoadingLocation = false;
      });

      if (retry == true) {
        return _getLocationWithRetry();
      }

      return;
    }

    try {
      final coords =
          await _locationService.getCurrentLocation();

      if (coords != null &&
          coords['latitude'] != 0.0 &&
          coords['longitude'] != 0.0) {
        final lat = coords['latitude']!;
        final lng = coords['longitude']!;

        await _saveLocation(lat, lng);

        if (!mounted) return;

        Navigator.pushReplacementNamed(
          context,
          AppRoutes.home,
        );
      } else {
        throw Exception('Invalid location');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Could not get location. Please try again.',
            ),
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        _isLoadingLocation = false;
      });
    }
  }

  // =========================
  // FIRST START
  // =========================

  Future<void> _startExploring() async {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your name'),
        ),
      );
      return;
    }

    await _saveUsername(name);

    await _getLocationWithRetry();
  }

  // =========================
  // UPDATE LOCATION
  // =========================

  Future<void> _updateLocation() async {
    await _getLocationWithRetry();
  }

  // =========================
  // CONTINUE WITHOUT UPDATE
  // =========================

  void _continueWithoutUpdating() {
    Navigator.pushReplacementNamed(
      context,
      AppRoutes.home,
    );
  }

  // =========================
  // UI
  // =========================

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ======================
          // BACKGROUND
          // ======================

          Image.asset(
            'assets/backgrounds/first_screen_background.png',
            fit: BoxFit.cover,
          ),

          // ======================
          // DARK OVERLAY
          // ======================

          Container(
            color: Colors.black.withOpacity(0.55),
          ),

          // ======================
          // CONTENT
          // ======================

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 80),

                  const Text(
                    'N.E.B.U.L.A.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Explore the night sky in real time',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 280),

           
                  if (_isFirstLaunch) ...[
                    TextField(
                      controller: _nameController,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter your name',
                        hintStyle: const TextStyle(
                          color: Colors.white54,
                        ),
                        filled: true,
                        fillColor:
                            Colors.black.withOpacity(
                          0.4,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isLoadingLocation
                            ? null
                            : () => OnTapHelper.onTap(
                                  _startExploring,
                                ),
                        child: _isLoadingLocation
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child:
                                    CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Start Exploring',
                              ),
                      ),
                    ),
                  ]

                  // ======================
                  // RETURNING USER
                  // ======================

                  else ...[
                    Text(
                      'Welcome back $_savedName',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Would you like to update your location for more accurate sky positioning?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isLoadingLocation
                            ? null
                            : () => OnTapHelper.onTap(
                                  _updateLocation,
                                ),
                        child: _isLoadingLocation
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child:
                                    CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Update Location',
                              ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton(
                        onPressed: () =>
                            OnTapHelper.onTap(
                          _continueWithoutUpdating,
                        ),
                        style:
                            OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Colors.white54,
                          ),
                        ),
                        child: const Text(
                          'Continue Without Updating',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],

                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}