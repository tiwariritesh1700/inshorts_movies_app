import 'package:equatable/equatable.dart';
import 'package:inshorts_movies_app/features/movies/data/models/top_rated_response.dart';
import '../../data/models/movie_result_adapter.dart';
import 'movie_entity.dart';

class TopRatedEntity extends Equatable {
  final int? page;
  final List<MovieEntity> movies;

  const TopRatedEntity({
    this.page,
    required this.movies,
  });

  factory TopRatedEntity.fromModel(TopRatedResponse model) {
    return TopRatedEntity(
      page: model.page,
      movies: model.results
          ?.map((m) => MovieEntity.fromModel(m))
          .toList() ??
          [],
    );
  }

  factory TopRatedEntity.fromHive(List<MovieResultHive> hiveMovies) {
    return TopRatedEntity(
      page: 1,
      movies: hiveMovies.map((m) => MovieEntity.fromHiveModel(m)).toList(),
    );
  }

  List<MovieResultHive> toHiveList() {
    return movies.map((e) => e.toHiveModel()).toList();
  }

  @override
  List<Object?> get props => [page, movies];
}
