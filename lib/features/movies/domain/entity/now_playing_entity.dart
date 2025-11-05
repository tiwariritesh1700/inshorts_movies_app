import 'package:equatable/equatable.dart';
import 'package:inshorts_movies_app/features/movies/data/models/now_playing_response.dart';
import '../../data/models/movie_result_adapter.dart';
import 'movie_entity.dart';

class NowPlayingEntity extends Equatable {
  final int? page;
  final List<MovieEntity> movies;

  const NowPlayingEntity({
    this.page,
    required this.movies,
  });

  factory NowPlayingEntity.fromModel(NowPlayingResponse model) {
    return NowPlayingEntity(
      page: model.page,
      movies: model.results
          ?.map((m) => MovieEntity.fromModel(m))
          .toList() ??
          [],
    );
  }


  factory NowPlayingEntity.fromHive(List<MovieResultHive> hiveMovies) {
    return NowPlayingEntity(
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
