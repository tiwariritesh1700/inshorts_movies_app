// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_rated_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TopRatedResponseImpl _$$TopRatedResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TopRatedResponseImpl(
      page: (json['page'] as num?)?.toInt(),
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => MovieResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TopRatedResponseImplToJson(
        _$TopRatedResponseImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'results': instance.results,
    };
