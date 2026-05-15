// helpers/on_tap_helper.dart
import 'package:nebula/data/services/local/sounds/sound_services.dart';

class OnTapHelper {
  static void onTap(Function() onTap) {
    SoundManager.click();
    onTap();
  }
}