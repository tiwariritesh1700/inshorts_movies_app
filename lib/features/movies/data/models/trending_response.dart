import 'package:freezed_annotation/freezed_annotation.dart';
import 'movie_result.dart';

part 'trending_response.freezed.dart';
part 'trending_response.g.dart';

@freezed
class TrendingResponse with _$TrendingResponse {
  const factory TrendingResponse({
    @JsonKey(name: "page") int? page,
    @JsonKey(name: "results") List<MovieResult>? results,
  }) = _TrendingResponse;

  factory TrendingResponse.fromJson(Map<String, dynamic> json) =>
      _$TrendingResponseFromJson(json);
}
