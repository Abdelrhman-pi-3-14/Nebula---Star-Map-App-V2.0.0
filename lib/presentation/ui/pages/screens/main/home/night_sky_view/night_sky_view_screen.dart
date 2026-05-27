// presentation/ui/pages/screens/main/home/night_sky_view/night_sky_view_screen.dart

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';
import 'package:lottie/lottie.dart';

import 'package:nebula/business_logic/cubit/night_sky_cubit/night_sky_cubit.dart';
import 'package:nebula/data/repositories/sensor_repos.dart';
import 'package:nebula/data/services/local/sensors/oreintation_service.dart';

class NightSkyViewScreen extends StatefulWidget {
  const NightSkyViewScreen({super.key});

  @override
  State<NightSkyViewScreen> createState() => _NightSkyViewScreenState();
}

class _NightSkyViewScreenState extends State<NightSkyViewScreen>
    with WidgetsBindingObserver {
  late final NightSkyCubit _cubit;
  final SensorRepository _repository = SensorRepository();
  StreamSubscription<OrientationData>? _sensorSubscription;
  
  bool _unityReady = false;
  NightSkySuccess? _cachedState;
  
  bool _showConstellations = true;
  bool _showLabels = true;

  // Last known orientation to keep messages consistent
  double _qx = 0.0, _qy = 0.0, _qz = 0.0, _qw = 1.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _cubit = context.read<NightSkyCubit>();
    _cubit.loadInitialData();
  }

  @override
  void dispose() {
    _stopForwardingSensorData();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }


  void _updateUnity() {
    if (!_unityReady || _cachedState == null) return;

    final data = {
      'lat': _cachedState!.latitude,
      'longitude': _cachedState!.longitude,
      'time': DateTime.parse(_cachedState!.utcTimeIso).millisecondsSinceEpoch,
      'showLines': _showConstellations,
      'showLabels': _showLabels,
      'gx': _qx, 
      'gy': _qy, 
      'gz': _qz, 
      'gw': _qw,
    };

    sendToUnity('FlutterBridge', 'OnReceiveData', jsonEncode(data));
  }

  void _startForwardingSensorData() {
    if (_sensorSubscription != null) return; // Don't restart if already running

    _sensorSubscription = _repository.orientationStream.listen((orientationData) {
      _qx = orientationData.qx;
      _qy = orientationData.qy;
      _qz = orientationData.qz;
      _qw = orientationData.qw;
      
      if (_unityReady) {
        _updateUnity();
      }
    });
  }

  void _stopForwardingSensorData() {
    _sensorSubscription?.cancel();
    _sensorSubscription = null;
  }

  void _toggleConstellations() {
    setState(() => _showConstellations = !_showConstellations);
    _updateUnity();
  }

  void _toggleLabels() {
    setState(() => _showLabels = !_showLabels);
    _updateUnity();
  }

  Future<void> _exitScene() async {
    _stopForwardingSensorData();
    _unityReady = false;
    pauseUnity();
    if (mounted) Navigator.pop(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    super.didChangeAppLifecycleState(lifecycleState);
    if (lifecycleState == AppLifecycleState.paused) {
      _stopForwardingSensorData(); // Stop sensors to save battery and prevent queue clogging
      pauseUnity();
    } else if (lifecycleState == AppLifecycleState.resumed) {
      resumeUnity();
      if (_cachedState != null) {
        // Give Unity a moment to wake up before starting sensor stream
        Timer(const Duration(milliseconds: 500), () {
          if (mounted) {
             _startForwardingSensorData();
             _updateUnity();
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocConsumer<NightSkyCubit, NightSkyState>(
        listener: (context, state) {
          if (state is NightSkyError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is NightSkySuccess) {
            _cachedState = state;
            _startForwardingSensorData();
          }
        },
        builder: (context, state) {
          if (state is NightSkyLoading) {
            return Center(child: Lottie.asset('assets/lottie/rocket.json', width: 200, height: 200));
          }
          if (state is NightSkyError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${state.message}', style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => _cubit.loadInitialData(), child: const Text('Retry')),
                ],
              ),
            );
          }
          if (state is NightSkySuccess) {
            return Stack(
              children: [
                Positioned.fill(
                  child: EmbedUnity(
                    onMessageFromUnity: (String message) {
                      debugPrint('📩 From Unity: $message');
                      if (message == 'UnityReady') {
                        setState(() {
                          _unityReady = true;
                        });
                        _updateUnity();
                      }
                    },
                  ),
                ),
                Positioned(
                  top: 50, left: 16,
                  child: SafeArea(
                    child: GestureDetector(
                      onTap: _exitScene,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.black.withOpacity(0.5), shape: BoxShape.circle),
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 16, bottom: 32,
                  child: Column(
                    children: [
                      _buildControlButton(
                        icon: _showConstellations ? Icons.blur_on : Icons.blur_off,
                        onTap: _toggleConstellations,
                      ),
                      const SizedBox(height: 12),
                      _buildControlButton(
                        icon: _showLabels ? Icons.label : Icons.label_off,
                        onTap: _toggleLabels,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildControlButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52, height: 52,
        decoration: BoxDecoration(color: Colors.black.withOpacity(0.5), shape: BoxShape.circle),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
