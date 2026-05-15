// data/services/local/sounds/sound_services.dart
import 'package:audioplayers/audioplayers.dart';
import 'package:nebula/data/local/shared_prefrences/shared_prefrences.dart';

class SoundManager {
  static bool isSoundEnabled = UserSharedPrefs.hasSound;
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> click() async {
    if (isSoundEnabled) {
      await _player.play(AssetSource("sounds/click.wav"));
    }
  }

  static Future<void> swipe() async {
    if (isSoundEnabled) {
      await _player.play(AssetSource("sounds/swipe.mp3"));
    }
  }

}
  
