import 'package:freezed_annotation/freezed_annotation.dart';
import 'movie_result.dart';

part 'search_response.freezed.dart';
part 'search_response.g.dart';

@freezed
class SearchResponse with _$SearchResponse {
  const factory SearchResponse({
    @JsonKey(name: "page") int? page,
    @JsonKey(name: "results") List<MovieResult>? results,
  }) = _SearchResponse;

  factory SearchResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchResponseFromJson(json);
}
