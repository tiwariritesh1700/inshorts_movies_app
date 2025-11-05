import '../../../../core/results.dart';
import '../entity/now_playing_entity.dart';
import '../entity/search_entity.dart';
import '../entity/top_rated_entity.dart';
import '../entity/trending_entity.dart';
import '../repositiory/movie_repository.dart';

class MovieUseCase {
  final MovieRepository _repository;

  MovieUseCase(this._repository);

  Future<Result<TrendingEntity>> getTrendingMovies() {
    return _repository.getTrendingMovies();
  }

  Future<Result<NowPlayingEntity>> getNowPlayingMovies() {
    return _repository.getNowPlayingMovies();
  }

  Future<Result<TopRatedEntity>> getTopRatedMovies() {
    return _repository.getTopRatedMovies();
  }

  Future<Result<SearchMovieEntity>> searchMovies(String query) {
    return _repository.searchMovies(query);
  }
}
