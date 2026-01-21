import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';

class MusicPlayerController extends GetxController
    with GetTickerProviderStateMixin {
  final MusicPlayerModel musicPlayer;
  MusicPlayerController({required this.musicPlayer});
  late final AudioPlayer player;
  late final AnimationController animationController;

  int currentIndex = 0;
  late MusicModel currentMusic;

  Duration totalDuration = Duration.zero;
  Duration currentPosition = Duration.zero;

  bool isPlaying = false;
  bool isLooping = false;
  bool isLoading = false;

  @override
  Future<void> onInit() async {
    super.onInit();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    currentIndex = musicPlayer.currentIndex;
    currentMusic = musicPlayer.musicList[currentIndex];
    Source musicSource;
    switch (currentMusic.source) {
      case AudioSource.asset:
        musicSource = AssetSource(currentMusic.audioPath);
      case AudioSource.network:
        musicSource = UrlSource(currentMusic.audioPath);
      default:
        musicSource = UrlSource(currentMusic.audioPath);
    }
    log('AUDIO LOADING');
    isLoading = true;
    player = AudioPlayer();

    // Update total duration
    player.onDurationChanged.listen((duration) {
      totalDuration = duration;
      isLoading = false;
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

    await player.setSource(musicSource);
    update();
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

  bool canGoNext() {
    return currentIndex < musicPlayer.musicList.length - 1;
  }

  bool canGoPrevious() {
    return currentIndex > 0;
  }

  Future<void> playNext() async {
    if (!canGoNext()) return;

    currentIndex++;
    await _loadMusic();
  }

  Future<void> playPrevious() async {
    if (!canGoPrevious()) return;

    currentIndex--;
    await _loadMusic();
  }

  Future<void> _loadMusic() async {
    isLoading = true;
    currentPosition = Duration.zero;
    totalDuration = Duration.zero;
    update();

    currentMusic = musicPlayer.musicList[currentIndex];
    Source musicSource;
    switch (currentMusic.source) {
      case AudioSource.asset:
        musicSource = AssetSource(currentMusic.audioPath);
        break;
      case AudioSource.network:
        musicSource = UrlSource(currentMusic.audioPath);
        break;
      default:
        musicSource = UrlSource(currentMusic.audioPath);
    }

    await player.stop();
    await player.setSource(musicSource);

    // If it was playing, resume playback after source is set
    // The duration will be updated by the listener
    if (isPlaying) {
      await player.resume();
    }
  }

  String formatTime(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inMinutes)}:${twoDigits(d.inSeconds.remainder(60))}";
  }

  Duration get remainingTime {
    if (totalDuration.inMilliseconds == 0) {
      return Duration.zero;
    }
    final remaining = totalDuration - currentPosition;
    return remaining.isNegative ? Duration.zero : remaining;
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
