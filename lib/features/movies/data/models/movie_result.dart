import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie_result.freezed.dart';
part 'movie_result.g.dart';

@freezed
class MovieResult with _$MovieResult {
  const factory MovieResult({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "title") String? title,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "overview") String? overview,
    @JsonKey(name: "poster_path") String? posterPath,
    @JsonKey(name: "backdrop_path") String? backdropPath,
    @JsonKey(name: "vote_average") double? voteAverage,
    @JsonKey(name: "release_date") String? releaseDate,
    @JsonKey(name: "popularity") double? popularity,
    @JsonKey(name: "original_language") String? originalLanguage,
    @JsonKey(name: "genre_ids") List<int>? genreIds,
  }) = _MovieResult;

  factory MovieResult.fromJson(Map<String, dynamic> json) =>
      _$MovieResultFromJson(json);
}
