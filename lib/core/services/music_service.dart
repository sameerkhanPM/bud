import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';

class MusicService {
  MusicService._();

  static MusicService? _instance;
  static MusicService get instance => _instance ??= MusicService._();

  static const _demoKey = 'cached_demo_tracks';
  static const _fullKey = 'cached_full_tracks';

  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://cuddle-buddies-admin.vercel.app'),
  );

  /// Returns cached demo tracks immediately (if available), then refreshes
  /// the cache in the background for the next launch.
  Future<List<MusicModel>> fetchDemoTracks() async {
    final cached = await _loadCache(_demoKey);
    if (cached != null) {
      _refreshAndCache('/api/music/demo', _demoKey).catchError((_) {});
      return cached;
    }
    return _refreshAndCache('/api/music/demo', _demoKey);
  }

  /// Returns cached full tracks immediately (if available), then refreshes
  /// the cache in the background for the next launch.
  Future<List<MusicModel>> fetchFullTracks() async {
    final cached = await _loadCache(_fullKey);
    if (cached != null) {
      _refreshAndCache('/api/music/full', _fullKey).catchError((_) {});
      return cached;
    }
    return _refreshAndCache('/api/music/full', _fullKey);
  }

  Future<List<MusicModel>> _refreshAndCache(
    String endpoint,
    String cacheKey,
  ) async {
    final response = await _dio.get<Map<String, dynamic>>(endpoint);
    final tracks =
        (response.data!['tracks'] as List<dynamic>).map(_toMusicModel).toList();
    await _saveCache(cacheKey, tracks);
    return tracks;
  }

  Future<List<MusicModel>?> _loadCache(String key) async {
    final json = await CacheManager.instance.getData(key);
    if (json == null || json.isEmpty) return null;
    try {
      final list = jsonDecode(json) as List<dynamic>;
      return list
          .map((e) => MusicModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveCache(String key, List<MusicModel> tracks) async {
    final json = jsonEncode(tracks.map((t) => t.toJson()).toList());
    await CacheManager.instance.saveData(key, json);
  }

  MusicModel _toMusicModel(dynamic t) => MusicModel(
    audioPath: t['audioUrl'] as String,
    source: AudioSource.network,
    name: t['name'] as String,
    image: (t['coverUrl'] as String?) ?? '',
  );
}
