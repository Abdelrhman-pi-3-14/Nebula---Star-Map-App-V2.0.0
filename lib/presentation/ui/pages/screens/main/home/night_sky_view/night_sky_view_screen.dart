// presentation/ui/pages/home/screens/main/home/night_sky_view/night_sky_view_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';

class NightSkyViewScreen extends StatefulWidget {
  const NightSkyViewScreen({super.key});

  @override
  State<NightSkyViewScreen> createState() => _NightSkyViewScreenState();
}

class _NightSkyViewScreenState extends State<NightSkyViewScreen>
    with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused) {
      pauseUnity();
    } else if (state == AppLifecycleState.resumed) {
      resumeUnity();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: EmbedUnity(
          onMessageFromUnity: onMessageFromUnity,
        ),
      ),
    );
  }

  void onMessageFromUnity(String message) {
    debugPrint("Message from Unity: $message");
  }
}
