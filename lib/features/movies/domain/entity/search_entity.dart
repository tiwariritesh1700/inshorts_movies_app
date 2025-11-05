import 'package:equatable/equatable.dart';
import 'package:inshorts_movies_app/features/movies/data/models/search_response.dart';
import '../../data/models/movie_result_adapter.dart';
import 'movie_entity.dart';

class SearchMovieEntity extends Equatable {
  final int? page;
  final List<MovieEntity> movies;

  const SearchMovieEntity({
    this.page,
    required this.movies,
  });

  factory SearchMovieEntity.fromModel(SearchResponse model) {
    return SearchMovieEntity(
      page: model.page,
      movies: model.results
          ?.map((m) => MovieEntity.fromModel(m))
          .toList() ??
          [],
    );
  }
  factory SearchMovieEntity.fromHive(List<MovieResultHive> hiveMovies) {
    return SearchMovieEntity(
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
