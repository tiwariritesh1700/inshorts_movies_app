import 'package:freezed_annotation/freezed_annotation.dart';
import 'movie_result.dart';

part 'top_rated_response.freezed.dart';
part 'top_rated_response.g.dart';

@freezed
class TopRatedResponse with _$TopRatedResponse {
  const factory TopRatedResponse({
    @JsonKey(name: "page") int? page,
    @JsonKey(name: "results") List<MovieResult>? results,
  }) = _TopRatedResponse;

  factory TopRatedResponse.fromJson(Map<String, dynamic> json) =>
      _$TopRatedResponseFromJson(json);
}
