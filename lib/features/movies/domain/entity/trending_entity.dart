import 'package:equatable/equatable.dart';
import '../../data/models/movie_result_adapter.dart';
import 'movie_entity.dart';
import '../../data/models/trending_response.dart';

class TrendingEntity extends Equatable {
  final int? page;
  final List<MovieEntity> movies;

  const TrendingEntity({
    this.page,
    required this.movies,
  });

  factory TrendingEntity.fromModel(TrendingResponse model) {
    return TrendingEntity(
      page: model.page,
      movies: model.results
          ?.map((m) => MovieEntity.fromModel(m))
          .toList() ??
          [],
    );
  }

  @override
  List<Object?> get props => [page, movies];

  factory TrendingEntity.fromHive(List<MovieResultHive> hiveMovies) {
    return TrendingEntity(
      page: 1,
      movies: hiveMovies.map((m) => MovieEntity.fromHiveModel(m)).toList(),
    );
  }

  List<MovieResultHive> toHiveList() {
    return movies.map((e) => e.toHiveModel()).toList();
  }
}
