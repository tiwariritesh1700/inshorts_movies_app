// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'now_playing_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NowPlayingResponse _$NowPlayingResponseFromJson(Map<String, dynamic> json) {
  return _NowPlayingResponse.fromJson(json);
}

/// @nodoc
mixin _$NowPlayingResponse {
  @JsonKey(name: "page")
  int? get page => throw _privateConstructorUsedError;
  @JsonKey(name: "results")
  List<MovieResult>? get results => throw _privateConstructorUsedError;

  /// Serializes this NowPlayingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NowPlayingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NowPlayingResponseCopyWith<NowPlayingResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NowPlayingResponseCopyWith<$Res> {
  factory $NowPlayingResponseCopyWith(
          NowPlayingResponse value, $Res Function(NowPlayingResponse) then) =
      _$NowPlayingResponseCopyWithImpl<$Res, NowPlayingResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "page") int? page,
      @JsonKey(name: "results") List<MovieResult>? results});
}

/// @nodoc
class _$NowPlayingResponseCopyWithImpl<$Res, $Val extends NowPlayingResponse>
    implements $NowPlayingResponseCopyWith<$Res> {
  _$NowPlayingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NowPlayingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? results = freezed,
  }) {
    return _then(_value.copyWith(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      results: freezed == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<MovieResult>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NowPlayingResponseImplCopyWith<$Res>
    implements $NowPlayingResponseCopyWith<$Res> {
  factory _$$NowPlayingResponseImplCopyWith(_$NowPlayingResponseImpl value,
          $Res Function(_$NowPlayingResponseImpl) then) =
      __$$NowPlayingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "page") int? page,
      @JsonKey(name: "results") List<MovieResult>? results});
}

/// @nodoc
class __$$NowPlayingResponseImplCopyWithImpl<$Res>
    extends _$NowPlayingResponseCopyWithImpl<$Res, _$NowPlayingResponseImpl>
    implements _$$NowPlayingResponseImplCopyWith<$Res> {
  __$$NowPlayingResponseImplCopyWithImpl(_$NowPlayingResponseImpl _value,
      $Res Function(_$NowPlayingResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of NowPlayingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? results = freezed,
  }) {
    return _then(_$NowPlayingResponseImpl(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      results: freezed == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<MovieResult>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NowPlayingResponseImpl implements _NowPlayingResponse {
  const _$NowPlayingResponseImpl(
      {@JsonKey(name: "page") this.page,
      @JsonKey(name: "results") final List<MovieResult>? results})
      : _results = results;

  factory _$NowPlayingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NowPlayingResponseImplFromJson(json);

  @override
  @JsonKey(name: "page")
  final int? page;
  final List<MovieResult>? _results;
  @override
  @JsonKey(name: "results")
  List<MovieResult>? get results {
    final value = _results;
    if (value == null) return null;
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'NowPlayingResponse(page: $page, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NowPlayingResponseImpl &&
            (identical(other.page, page) || other.page == page) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, page, const DeepCollectionEquality().hash(_results));

  /// Create a copy of NowPlayingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NowPlayingResponseImplCopyWith<_$NowPlayingResponseImpl> get copyWith =>
      __$$NowPlayingResponseImplCopyWithImpl<_$NowPlayingResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NowPlayingResponseImplToJson(
      this,
    );
  }
}

abstract class _NowPlayingResponse implements NowPlayingResponse {
  const factory _NowPlayingResponse(
          {@JsonKey(name: "page") final int? page,
          @JsonKey(name: "results") final List<MovieResult>? results}) =
      _$NowPlayingResponseImpl;

  factory _NowPlayingResponse.fromJson(Map<String, dynamic> json) =
      _$NowPlayingResponseImpl.fromJson;

  @override
  @JsonKey(name: "page")
  int? get page;
  @override
  @JsonKey(name: "results")
  List<MovieResult>? get results;

  /// Create a copy of NowPlayingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NowPlayingResponseImplCopyWith<_$NowPlayingResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
