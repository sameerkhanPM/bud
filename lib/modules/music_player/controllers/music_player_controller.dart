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

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    player = AudioPlayer();
    player.setSource(AssetSource('music/dummy_1.mp3'));

    // Update total duration
    player.onDurationChanged.listen((duration) {
      totalDuration = duration;
      update();
    });

    // Update current position
    player.onPositionChanged.listen((position) {
      currentPosition = position;
      update();
    });

    // Player state listener
    player.onPlayerStateChanged.listen((state) {
      isPlaying = state == PlayerState.playing;
      isPlaying ? animationController.forward() : animationController.reverse();
      update();
    });

    player.onPlayerComplete.listen((_) {
      // Only reset position and state if not looping
      // When looping, the audio will restart automatically and position will update naturally
      if (!isLooping) {
        currentPosition = Duration.zero;
        isPlaying = false;
        animationController.reverse(); // show PLAY button again
        update();
      }
    });
  }

  void toggleAudioPlayPause() async {
    if (isPlaying) {
      await player.pause();
    } else {
      await player.resume();
    }
  }

  void toggleLoop() {
    isLooping = !isLooping;
    player.setReleaseMode(isLooping ? ReleaseMode.loop : ReleaseMode.stop);
    update();
  }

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
    super.onClose();
    // Future.delayed(Duration.zero, () {
    player.dispose();
    animationController.dispose();
    // });
  }
}
