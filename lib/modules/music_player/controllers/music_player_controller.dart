import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MusicPlayerController extends GetxController
    with GetTickerProviderStateMixin {
  late final AudioPlayer player;
  late final AnimationController animationController;

  Duration totalDuration = Duration.zero;
  Duration currentPosition = Duration.zero;

  bool isPlaying = false;
  bool isLooping = false;

  @override
  void onInit() {
    super.onInit();

    /// Animation Controller for Play/Pause Button
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    /// Audio Player
    player = AudioPlayer();

    /// Load Dummy Asset
    player.setSource(AssetSource("music/dummy_1.mp3"));

    /// Listen Duration
    player.onDurationChanged.listen((duration) {
      totalDuration = duration;
      update();
    });

    /// Listen Position
    player.onPositionChanged.listen((position) {
      currentPosition = position;
      update();
    });

    /// Handle Player State
    player.onPlayerStateChanged.listen((state) {
      isPlaying = state == PlayerState.playing;
      if (isPlaying) {
        animationController.forward();
      } else {
        animationController.reverse();
      }
      update();
    });
  }

  /// Play / Pause Toggle
  void toggleAudioPlayPause() async {
    if (isPlaying) {
      await player.pause();
    } else {
      await player.resume();
    }
  }

  /// Loop Toggle
  void toggleLoop() {
    isLooping = !isLooping;
    player.setReleaseMode(isLooping ? ReleaseMode.loop : ReleaseMode.stop);
    update();
  }

  /// Seek Slider Movement
  void seekTo(double value) {
    final position = Duration(
      milliseconds: (value * totalDuration.inMilliseconds).toInt(),
    );
    player.seek(position);
  }

  String formatTime(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inMinutes)}:${twoDigits(d.inSeconds.remainder(60))}";
  }

  @override
  void onClose() {
    player.dispose();
    animationController.dispose();
    super.onClose();
  }
}
