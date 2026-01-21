// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'music_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MusicModel _$MusicModelFromJson(Map<String, dynamic> json) {
  return _MusicModel.fromJson(json);
}

/// @nodoc
mixin _$MusicModel {
  String get audioPath => throw _privateConstructorUsedError;
  AudioSource get source => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String? get subTitle => throw _privateConstructorUsedError;

  /// Serializes this MusicModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MusicModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MusicModelCopyWith<MusicModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MusicModelCopyWith<$Res> {
  factory $MusicModelCopyWith(
    MusicModel value,
    $Res Function(MusicModel) then,
  ) = _$MusicModelCopyWithImpl<$Res, MusicModel>;
  @useResult
  $Res call({
    String audioPath,
    AudioSource source,
    String name,
    String image,
    String? subTitle,
  });
}

/// @nodoc
class _$MusicModelCopyWithImpl<$Res, $Val extends MusicModel>
    implements $MusicModelCopyWith<$Res> {
  _$MusicModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MusicModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? audioPath = null,
    Object? source = null,
    Object? name = null,
    Object? image = null,
    Object? subTitle = freezed,
  }) {
    return _then(
      _value.copyWith(
            audioPath: null == audioPath
                ? _value.audioPath
                : audioPath // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as AudioSource,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
            subTitle: freezed == subTitle
                ? _value.subTitle
                : subTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MusicModelImplCopyWith<$Res>
    implements $MusicModelCopyWith<$Res> {
  factory _$$MusicModelImplCopyWith(
    _$MusicModelImpl value,
    $Res Function(_$MusicModelImpl) then,
  ) = __$$MusicModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String audioPath,
    AudioSource source,
    String name,
    String image,
    String? subTitle,
  });
}

/// @nodoc
class __$$MusicModelImplCopyWithImpl<$Res>
    extends _$MusicModelCopyWithImpl<$Res, _$MusicModelImpl>
    implements _$$MusicModelImplCopyWith<$Res> {
  __$$MusicModelImplCopyWithImpl(
    _$MusicModelImpl _value,
    $Res Function(_$MusicModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MusicModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? audioPath = null,
    Object? source = null,
    Object? name = null,
    Object? image = null,
    Object? subTitle = freezed,
  }) {
    return _then(
      _$MusicModelImpl(
        audioPath: null == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as AudioSource,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
        subTitle: freezed == subTitle
            ? _value.subTitle
            : subTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MusicModelImpl implements _MusicModel {
  const _$MusicModelImpl({
    required this.audioPath,
    required this.source,
    required this.name,
    required this.image,
    this.subTitle,
  });

  factory _$MusicModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MusicModelImplFromJson(json);

  @override
  final String audioPath;
  @override
  final AudioSource source;
  @override
  final String name;
  @override
  final String image;
  @override
  final String? subTitle;

  @override
  String toString() {
    return 'MusicModel(audioPath: $audioPath, source: $source, name: $name, image: $image, subTitle: $subTitle)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MusicModelImpl &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.subTitle, subTitle) ||
                other.subTitle == subTitle));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, audioPath, source, name, image, subTitle);

  /// Create a copy of MusicModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MusicModelImplCopyWith<_$MusicModelImpl> get copyWith =>
      __$$MusicModelImplCopyWithImpl<_$MusicModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MusicModelImplToJson(this);
  }
}

abstract class _MusicModel implements MusicModel {
  const factory _MusicModel({
    required final String audioPath,
    required final AudioSource source,
    required final String name,
    required final String image,
    final String? subTitle,
  }) = _$MusicModelImpl;

  factory _MusicModel.fromJson(Map<String, dynamic> json) =
      _$MusicModelImpl.fromJson;

  @override
  String get audioPath;
  @override
  AudioSource get source;
  @override
  String get name;
  @override
  String get image;
  @override
  String? get subTitle;

  /// Create a copy of MusicModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MusicModelImplCopyWith<_$MusicModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
