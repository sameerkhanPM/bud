import 'package:get/get.dart';

class PlaybackAndAudioController extends GetxController {
  // Switch states
  bool _backgroundPlayback = false;
  bool _autoplayOnLaunch = false;
  bool _lockScreenControls = false;
  bool _bluetoothAutoConnect = false;

  // Dropdown state
  String _audioQuality = 'Medium';

  // Getters
  bool get backgroundPlayback => _backgroundPlayback;
  bool get autoplayOnLaunch => _autoplayOnLaunch;
  bool get lockScreenControls => _lockScreenControls;
  bool get bluetoothAutoConnect => _bluetoothAutoConnect;
  String get audioQuality => _audioQuality;

  // Methods to update switch states
  void toggleBackgroundPlayback(bool value) {
    _backgroundPlayback = value;
    update();
  }

  void toggleAutoplayOnLaunch(bool value) {
    _autoplayOnLaunch = value;
    update();
  }

  void toggleLockScreenControls(bool value) {
    _lockScreenControls = value;
    update();
  }

  void toggleBluetoothAutoConnect(bool value) {
    _bluetoothAutoConnect = value;
    update();
  }

  // Method to update audio quality
  void updateAudioQuality(String? value) {
    if (value != null) {
      _audioQuality = value;
      update();
    }
  }
}
