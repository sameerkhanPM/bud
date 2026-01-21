// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MusicModelImpl _$$MusicModelImplFromJson(Map<String, dynamic> json) =>
    _$MusicModelImpl(
      audioPath: json['audioPath'] as String,
      source: $enumDecode(_$AudioSourceEnumMap, json['source']),
      name: json['name'] as String,
      image: json['image'] as String,
      subTitle: json['subTitle'] as String?,
    );

Map<String, dynamic> _$$MusicModelImplToJson(_$MusicModelImpl instance) =>
    <String, dynamic>{
      'audioPath': instance.audioPath,
      'source': _$AudioSourceEnumMap[instance.source]!,
      'name': instance.name,
      'image': instance.image,
      'subTitle': instance.subTitle,
    };

const _$AudioSourceEnumMap = {
  AudioSource.asset: 'asset',
  AudioSource.file: 'file',
  AudioSource.network: 'network',
  AudioSource.url: 'url',
};
