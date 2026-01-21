// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_player_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MusicPlayerModelImpl _$$MusicPlayerModelImplFromJson(
  Map<String, dynamic> json,
) => _$MusicPlayerModelImpl(
  musicList: (json['musicList'] as List<dynamic>)
      .map((e) => MusicModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  currentIndex: (json['currentIndex'] as num).toInt(),
);

Map<String, dynamic> _$$MusicPlayerModelImplToJson(
  _$MusicPlayerModelImpl instance,
) => <String, dynamic>{
  'musicList': instance.musicList,
  'currentIndex': instance.currentIndex,
};
