// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trending_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TrendingResponse _$TrendingResponseFromJson(Map<String, dynamic> json) {
  return _TrendingResponse.fromJson(json);
}

/// @nodoc
mixin _$TrendingResponse {
  @JsonKey(name: "page")
  int? get page => throw _privateConstructorUsedError;
  @JsonKey(name: "results")
  List<MovieResult>? get results => throw _privateConstructorUsedError;

  /// Serializes this TrendingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrendingResponseCopyWith<TrendingResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrendingResponseCopyWith<$Res> {
  factory $TrendingResponseCopyWith(
          TrendingResponse value, $Res Function(TrendingResponse) then) =
      _$TrendingResponseCopyWithImpl<$Res, TrendingResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: "page") int? page,
      @JsonKey(name: "results") List<MovieResult>? results});
}

/// @nodoc
class _$TrendingResponseCopyWithImpl<$Res, $Val extends TrendingResponse>
    implements $TrendingResponseCopyWith<$Res> {
  _$TrendingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrendingResponse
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
abstract class _$$TrendingResponseImplCopyWith<$Res>
    implements $TrendingResponseCopyWith<$Res> {
  factory _$$TrendingResponseImplCopyWith(_$TrendingResponseImpl value,
          $Res Function(_$TrendingResponseImpl) then) =
      __$$TrendingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "page") int? page,
      @JsonKey(name: "results") List<MovieResult>? results});
}

/// @nodoc
class __$$TrendingResponseImplCopyWithImpl<$Res>
    extends _$TrendingResponseCopyWithImpl<$Res, _$TrendingResponseImpl>
    implements _$$TrendingResponseImplCopyWith<$Res> {
  __$$TrendingResponseImplCopyWithImpl(_$TrendingResponseImpl _value,
      $Res Function(_$TrendingResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of TrendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? results = freezed,
  }) {
    return _then(_$TrendingResponseImpl(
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
class _$TrendingResponseImpl implements _TrendingResponse {
  const _$TrendingResponseImpl(
      {@JsonKey(name: "page") this.page,
      @JsonKey(name: "results") final List<MovieResult>? results})
      : _results = results;

  factory _$TrendingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrendingResponseImplFromJson(json);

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
    return 'TrendingResponse(page: $page, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrendingResponseImpl &&
            (identical(other.page, page) || other.page == page) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, page, const DeepCollectionEquality().hash(_results));

  /// Create a copy of TrendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrendingResponseImplCopyWith<_$TrendingResponseImpl> get copyWith =>
      __$$TrendingResponseImplCopyWithImpl<_$TrendingResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrendingResponseImplToJson(
      this,
    );
  }
}

abstract class _TrendingResponse implements TrendingResponse {
  const factory _TrendingResponse(
          {@JsonKey(name: "page") final int? page,
          @JsonKey(name: "results") final List<MovieResult>? results}) =
      _$TrendingResponseImpl;

  factory _TrendingResponse.fromJson(Map<String, dynamic> json) =
      _$TrendingResponseImpl.fromJson;

  @override
  @JsonKey(name: "page")
  int? get page;
  @override
  @JsonKey(name: "results")
  List<MovieResult>? get results;

  /// Create a copy of TrendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrendingResponseImplCopyWith<_$TrendingResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
