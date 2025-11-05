  import 'package:hive/hive.dart';
import '../models/movie_result.dart';

part 'movie_result_adapter.g.dart';

@HiveType(typeId: 0)
class MovieResultHive extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String? title;

  @HiveField(2)
  String? overview;

  @HiveField(3)
  String? posterPath;

  @HiveField(4)
  String? backdropPath;

  @HiveField(5)
  double? voteAverage;

  @HiveField(6)
  String? releaseDate;

  @HiveField(7)
  double? popularity;

  @HiveField(8)
  String? originalLanguage;

  @HiveField(9)
  List<int>? genreIds;

  MovieResultHive({
    required this.id,
    this.title,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.voteAverage,
    this.releaseDate,
    this.popularity,
    this.originalLanguage,
    this.genreIds,
  });

  // Conversion helpers
  factory MovieResultHive.fromModel(MovieResult model) => MovieResultHive(
    id: model.id,
    title: model.title ?? model.name ?? '',
    overview: model.overview,
    posterPath: model.posterPath,
    backdropPath: model.backdropPath,
    voteAverage: model.voteAverage,
    releaseDate: model.releaseDate,
    popularity: model.popularity,
    originalLanguage: model.originalLanguage,
    genreIds: model.genreIds,
  );

  MovieResult toModel() => MovieResult(
    id: id,
    title: title,
    overview: overview,
    posterPath: posterPath,
    backdropPath: backdropPath,
    voteAverage: voteAverage,
    releaseDate: releaseDate,
    popularity: popularity,
    originalLanguage: originalLanguage,
    genreIds: genreIds,
  );
}
