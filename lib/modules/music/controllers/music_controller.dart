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
      audioPath: 'music/snow_daze.wav',
      source: AudioSource.asset,
      name: 'Snow Daze',
      subTitle: 'Lofi Girl',
      image: 'assets/images/snow_daze_cover.jpeg',
    ),
    MusicModel(
      audioPath: 'music/curiosity.wav',
      source: AudioSource.asset,
      name: 'Curiosity',
      subTitle: 'Moonlight',
      image: 'assets/images/curiosity_cover.jpeg',
    ),
    MusicModel(
      audioPath: 'music/austin\'s_revenge.wav',
      source: AudioSource.asset,
      name: 'Austin\'s Revenge',
      subTitle: 'The Revengers',
      image: 'assets/images/dummy_image_5.png',
    ),
    MusicModel(
      audioPath: 'music/ladybird.wav',
      source: AudioSource.asset,
      name: 'Ladybird',
      subTitle: 'Nature Symphony',
      image: 'assets/images/dummy_image_4.png',
    ),
    MusicModel(
      audioPath: 'music/Long walk In Autumn.wav',
      source: AudioSource.asset,
      name: 'Long Walk In Autumn',
      subTitle: 'Autumn Vibes',
      image: 'assets/images/long_walk_cover.png',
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
