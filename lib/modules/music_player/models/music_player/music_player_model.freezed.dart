// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'music_player_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MusicPlayerModel _$MusicPlayerModelFromJson(Map<String, dynamic> json) {
  return _MusicPlayerModel.fromJson(json);
}

/// @nodoc
mixin _$MusicPlayerModel {
  List<MusicModel> get musicList => throw _privateConstructorUsedError;
  int get currentIndex => throw _privateConstructorUsedError;

  /// Serializes this MusicPlayerModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MusicPlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MusicPlayerModelCopyWith<MusicPlayerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MusicPlayerModelCopyWith<$Res> {
  factory $MusicPlayerModelCopyWith(
    MusicPlayerModel value,
    $Res Function(MusicPlayerModel) then,
  ) = _$MusicPlayerModelCopyWithImpl<$Res, MusicPlayerModel>;
  @useResult
  $Res call({List<MusicModel> musicList, int currentIndex});
}

/// @nodoc
class _$MusicPlayerModelCopyWithImpl<$Res, $Val extends MusicPlayerModel>
    implements $MusicPlayerModelCopyWith<$Res> {
  _$MusicPlayerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MusicPlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? musicList = null, Object? currentIndex = null}) {
    return _then(
      _value.copyWith(
            musicList: null == musicList
                ? _value.musicList
                : musicList // ignore: cast_nullable_to_non_nullable
                      as List<MusicModel>,
            currentIndex: null == currentIndex
                ? _value.currentIndex
                : currentIndex // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MusicPlayerModelImplCopyWith<$Res>
    implements $MusicPlayerModelCopyWith<$Res> {
  factory _$$MusicPlayerModelImplCopyWith(
    _$MusicPlayerModelImpl value,
    $Res Function(_$MusicPlayerModelImpl) then,
  ) = __$$MusicPlayerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<MusicModel> musicList, int currentIndex});
}

/// @nodoc
class __$$MusicPlayerModelImplCopyWithImpl<$Res>
    extends _$MusicPlayerModelCopyWithImpl<$Res, _$MusicPlayerModelImpl>
    implements _$$MusicPlayerModelImplCopyWith<$Res> {
  __$$MusicPlayerModelImplCopyWithImpl(
    _$MusicPlayerModelImpl _value,
    $Res Function(_$MusicPlayerModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MusicPlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? musicList = null, Object? currentIndex = null}) {
    return _then(
      _$MusicPlayerModelImpl(
        musicList: null == musicList
            ? _value._musicList
            : musicList // ignore: cast_nullable_to_non_nullable
                  as List<MusicModel>,
        currentIndex: null == currentIndex
            ? _value.currentIndex
            : currentIndex // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MusicPlayerModelImpl implements _MusicPlayerModel {
  const _$MusicPlayerModelImpl({
    required final List<MusicModel> musicList,
    required this.currentIndex,
  }) : _musicList = musicList;

  factory _$MusicPlayerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MusicPlayerModelImplFromJson(json);

  final List<MusicModel> _musicList;
  @override
  List<MusicModel> get musicList {
    if (_musicList is EqualUnmodifiableListView) return _musicList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_musicList);
  }

  @override
  final int currentIndex;

  @override
  String toString() {
    return 'MusicPlayerModel(musicList: $musicList, currentIndex: $currentIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MusicPlayerModelImpl &&
            const DeepCollectionEquality().equals(
              other._musicList,
              _musicList,
            ) &&
            (identical(other.currentIndex, currentIndex) ||
                other.currentIndex == currentIndex));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_musicList),
    currentIndex,
  );

  /// Create a copy of MusicPlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MusicPlayerModelImplCopyWith<_$MusicPlayerModelImpl> get copyWith =>
      __$$MusicPlayerModelImplCopyWithImpl<_$MusicPlayerModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MusicPlayerModelImplToJson(this);
  }
}

abstract class _MusicPlayerModel implements MusicPlayerModel {
  const factory _MusicPlayerModel({
    required final List<MusicModel> musicList,
    required final int currentIndex,
  }) = _$MusicPlayerModelImpl;

  factory _MusicPlayerModel.fromJson(Map<String, dynamic> json) =
      _$MusicPlayerModelImpl.fromJson;

  @override
  List<MusicModel> get musicList;
  @override
  int get currentIndex;

  /// Create a copy of MusicPlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MusicPlayerModelImplCopyWith<_$MusicPlayerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
