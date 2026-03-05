import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';

class MusicPlayerController extends GetxController
    with GetTickerProviderStateMixin {
  MusicPlayerModel? musicPlayer;

  AudioPlayer? _player;
  AudioPlayer get player => _player ??= AudioPlayer();

  late final AnimationController animationController;

  int currentIndex = 0;
  MusicModel? currentMusic;

  Duration totalDuration = Duration.zero;
  Duration currentPosition = Duration.zero;

  bool isPlaying = false;
  bool isLooping = false;
  bool isLoading = false;
  bool isShuffling = false;

  void toggleShuffle() {
    isShuffling = !isShuffling;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _setupPlayerListeners();
  }

  void _setupPlayerListeners() {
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
      if (!isLooping) {
        if (canGoNext() || isShuffling) {
          playNext();
        } else {
          currentPosition = Duration.zero;
          isPlaying = false;
          animationController.reverse();
          update();
        }
      }
    });
  }

  Future<void> setPlaylist(MusicPlayerModel model) async {
    // Check if we're already playing this exact song from this playlist
    // OR if we're already playing what the model requests at its currentIndex
    if (musicPlayer != null &&
        currentMusic != null &&
        model.musicList[model.currentIndex].audioPath ==
            currentMusic!.audioPath) {
      // Just update the list reference and internal index, but don't reload
      musicPlayer = model.copyWith(currentIndex: model.currentIndex);
      currentIndex = model.currentIndex;
      update();
      return;
    }

    musicPlayer = model;
    currentIndex = model.currentIndex;
    await _loadMusic();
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
    if (musicPlayer == null) return false;
    return currentIndex < musicPlayer!.musicList.length - 1;
  }

  bool canGoPrevious() {
    return currentIndex > 0;
  }

  Future<void> playNext() async {
    if (isShuffling && musicPlayer != null) {
      final List<int> indexes = List.generate(
        musicPlayer!.musicList.length,
        (index) => index,
      );
      indexes.remove(currentIndex);
      if (indexes.isNotEmpty) {
        currentIndex = (indexes..shuffle()).first;
      }
    } else {
      if (!canGoNext()) return;
      currentIndex++;
    }
    await _loadMusic();
  }

  Future<void> playPrevious() async {
    if (!canGoPrevious()) return;

    currentIndex--;
    await _loadMusic();
  }

  Future<void> _loadMusic() async {
    if (musicPlayer == null) return;

    isLoading = true;
    currentPosition = Duration.zero;
    totalDuration = Duration.zero;
    update();

    currentIndex = currentIndex.clamp(0, musicPlayer!.musicList.length - 1);
    musicPlayer = musicPlayer!.copyWith(currentIndex: currentIndex);
    currentMusic = musicPlayer!.musicList[currentIndex];
    Source musicSource;
    switch (currentMusic!.source) {
      case AudioSource.asset:
        musicSource = AssetSource(currentMusic!.audioPath);
        break;
      case AudioSource.network:
        musicSource = UrlSource(currentMusic!.audioPath);
        break;
      default:
        musicSource = UrlSource(currentMusic!.audioPath);
    }

    await player.stop();
    await player.setSource(musicSource);

    // Always start playing when skip/next is triggered or auto-playing
    await player.resume();
  }

  String formatTime(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inMinutes)}:${twoDigits(d.inSeconds.remainder(60))}";
  }

  void stopAndClosePlayer() async {
    await player.stop();
    musicPlayer = null;
    currentMusic = null;
    currentIndex = 0;
    currentPosition = Duration.zero;
    totalDuration = Duration.zero;
    isPlaying = false;
    update();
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
