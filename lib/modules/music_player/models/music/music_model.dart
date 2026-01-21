import 'package:freezed_annotation/freezed_annotation.dart';

part 'music_model.freezed.dart';
part 'music_model.g.dart';

@Freezed(toJson: true, fromJson: true)
class MusicModel with _$MusicModel {
  const factory MusicModel({
    required String audioPath,
    required AudioSource source,
    required String name,
    required String image,
    String? subTitle,
  }) = _MusicModel;

  factory MusicModel.fromJson(Map<String, dynamic> json) =>
      _$MusicModelFromJson(json);
}

@JsonEnum()
enum AudioSource {
  @JsonValue('asset')
  asset,
  @JsonValue('file')
  file,
  @JsonValue('network')
  network,
  @JsonValue('url')
  url,
}
