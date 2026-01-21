import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:key_change_entertainment/modules/music_player/models/music/music_model.dart';

part 'music_player_model.freezed.dart';
part 'music_player_model.g.dart';

@Freezed(toJson: true, fromJson: true)
class MusicPlayerModel with _$MusicPlayerModel {
  const factory MusicPlayerModel({
    required List<MusicModel> musicList,
    required int currentIndex,
  }) = _MusicPlayerModel;


  factory MusicPlayerModel.fromJson(Map<String, dynamic> json) =>
      _$MusicPlayerModelFromJson(json);
}
