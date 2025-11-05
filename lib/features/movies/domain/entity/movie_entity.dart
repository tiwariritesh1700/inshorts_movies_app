import 'package:equatable/equatable.dart';
import '../../data/models/movie_result.dart';
import '../../data/models/movie_result_adapter.dart';

class MovieEntity extends Equatable {
  final int id;
  final String title;
  final String? overview;
  final String? posterPath;
  final String? releaseDate;
  final double? voteAverage;

  const MovieEntity({
    required this.id,
    required this.title,
    this.overview,
    this.posterPath,
    this.releaseDate,
    this.voteAverage,
  });

  /// ✅ From API model
  factory MovieEntity.fromModel(MovieResult model) {
    return MovieEntity(
      id: model.id,
      title: model.title ?? model.name ?? 'Unknown',
      overview: model.overview,
      posterPath: model.posterPath,
      releaseDate: model.releaseDate,
      voteAverage: model.voteAverage,
    );
  }

  /// ✅ From Hive model
  factory MovieEntity.fromHiveModel(MovieResultHive hiveModel) {
    return MovieEntity(
      id: hiveModel.id,
      title: hiveModel.title ?? 'Unknown',
      overview: hiveModel.overview,
      posterPath: hiveModel.posterPath,
      releaseDate: hiveModel.releaseDate,
      voteAverage: hiveModel.voteAverage,
    );
  }

  /// ✅ Convert to Hive model for saving
  MovieResultHive toHiveModel() {
    return MovieResultHive(
      id: id,
      title: title,
      overview: overview,
      posterPath: posterPath,
      backdropPath: null,
      voteAverage: voteAverage,
      releaseDate: releaseDate,
      popularity: null,
      originalLanguage: null,
      genreIds: [],
    );
  }

  @override
  List<Object?> get props =>
      [id, title, overview, posterPath, releaseDate, voteAverage];
}
