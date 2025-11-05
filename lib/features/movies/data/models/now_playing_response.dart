import 'package:freezed_annotation/freezed_annotation.dart';
import 'movie_result.dart';

part 'now_playing_response.freezed.dart';
part 'now_playing_response.g.dart';

@freezed
class NowPlayingResponse with _$NowPlayingResponse {
  const factory NowPlayingResponse({
    @JsonKey(name: "page") int? page,
    @JsonKey(name: "results") List<MovieResult>? results,
  }) = _NowPlayingResponse;

  factory NowPlayingResponse.fromJson(Map<String, dynamic> json) =>
      _$NowPlayingResponseFromJson(json);
}
