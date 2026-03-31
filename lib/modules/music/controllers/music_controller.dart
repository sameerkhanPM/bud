import 'dart:convert';
import 'package:get/get.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';

class MusicController extends GetxController {
  final List<Map<String, dynamic>> playlists = [];

  final List<MusicModel> availableSongs = [
    MusicModel(
      audioPath: 'Song + Cover/Snow Daze/Snow Daze .wav',
      source: AudioSource.asset,
      name: 'Snow Daze',
      subTitle: 'Key Change Entertainment',
      image: 'assets/Song + Cover/Snow Daze/final cover for snow daze.jpeg',
    ),
    MusicModel(
      audioPath: 'Song + Cover/Curiosity/Curiosity .wav',
      source: AudioSource.asset,
      name: 'Curiosity',
      subTitle: 'Key Change Entertainment',
      image: 'assets/Song + Cover/Curiosity/final cover for Curiosity .png',
    ),
    MusicModel(
      audioPath: "Song + Cover/Austin's Revenge/Austin's Revenge.wav",
      source: AudioSource.asset,
      name: "Austin's Revenge",
      subTitle: 'Key Change Entertainment',
      image: "assets/Song + Cover/Austin's Revenge/final cover for Austin's Revenge .png",
    ),
    MusicModel(
      audioPath: 'Song + Cover/Lady Bird/Lady Bird .wav',
      source: AudioSource.asset,
      name: 'Lady Bird',
      subTitle: 'Key Change Entertainment',
      image: 'assets/Song + Cover/Lady Bird/final cover for Lady Bird .jpeg',
    ),
    MusicModel(
      audioPath: "Song + Cover/Astro's  Dream/Astro's Dream .wav",
      source: AudioSource.asset,
      name: "Astro's Dream",
      subTitle: 'Key Change Entertainment',
      image: "assets/Song + Cover/Astro's  Dream/final cover for Astro's Dream .png",
    ),
    MusicModel(
      audioPath: 'Song + Cover/Chance of Rain/Chance Of Rain .wav',
      source: AudioSource.asset,
      name: 'Chance of Rain',
      subTitle: 'Key Change Entertainment',
      image: 'assets/Song + Cover/Chance of Rain/final cover for chance of rain .png',
    ),
    MusicModel(
      audioPath: 'Song + Cover/Paint By Numbers/Paint By Numbers.wav',
      source: AudioSource.asset,
      name: 'Paint By Numbers',
      subTitle: 'Key Change Entertainment',
      image: 'assets/Song + Cover/Paint By Numbers/Paint By Numbers.png',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    _loadPlaylists();
  }

  Future<void> _loadPlaylists() async {
    String? saved = await CacheManager.instance.getData(AppConstants.playlists);
    if (saved != null && saved.isNotEmpty) {
      try {
        final List<dynamic> decoded = jsonDecode(saved);
        playlists.clear();
        for (var p in decoded) {
          final title = p['title'] as String;
          final songsList = p['songs'] as List<dynamic>;
          final songs = songsList
              .map((s) => MusicModel.fromJson(s as Map<String, dynamic>))
              .toList();
          playlists.add({'title': title, 'songs': songs});
        }
      } catch (e) {
        _populateDefaultPlaylists();
      }
    } else {
      _populateDefaultPlaylists();
    }
    update();
  }

  void _populateDefaultPlaylists() {
    playlists.addAll([
      {'title': 'Favorites', 'songs': <MusicModel>[]},
    ]);
    _savePlaylists();
  }

  Future<void> _savePlaylists() async {
    final encoded = jsonEncode(
      playlists
          .map(
            (p) => {
              'title': p['title'],
              'songs': (p['songs'] as List<MusicModel>)
                  .map((s) => s.toJson())
                  .toList(),
            },
          )
          .toList(),
    );
    await CacheManager.instance.saveData(AppConstants.playlists, encoded);
    update();
  }

  void createNewPlaylist(String title) {
    if (title.trim().isEmpty) return;
    playlists.add({'title': title.trim(), 'songs': <MusicModel>[]});
    _savePlaylists();
    AppToaster.showToast(
      'Created',
      subTitle: 'Playlist $title created.',
      type: ToastificationType.success,
    );
  }

  void deletePlaylist(int index) {
    String title = playlists[index]['title'];
    playlists.removeAt(index);
    _savePlaylists();
    AppToaster.showToast(
      'Deleted',
      subTitle: 'Playlist $title deleted.',
      type: ToastificationType.success,
    );
  }

  void addSongToPlaylist(int playlistIndex, MusicModel song) {
    final songs = playlists[playlistIndex]['songs'] as List<MusicModel>;
    if (!songs.any((s) => s.audioPath == song.audioPath)) {
      songs.add(song);
      _savePlaylists();
      AppToaster.showToast(
        'Added',
        subTitle: '${song.name} added.',
        type: ToastificationType.success,
      );
    } else {
      AppToaster.showToast(
        'Exists',
        subTitle: 'Song already in playlist.',
        type: ToastificationType.warning,
      );
    }
  }

  void removeSongFromPlaylist(int playlistIndex, int songIndex) {
    final songs = playlists[playlistIndex]['songs'] as List<MusicModel>;
    songs.removeAt(songIndex);
    _savePlaylists();
    AppToaster.showToast(
      'Removed',
      subTitle: 'Song removed.',
      type: ToastificationType.success,
    );
  }
}
