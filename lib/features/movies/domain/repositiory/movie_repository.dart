import '../../../../core/results.dart';
import '../entity/now_playing_entity.dart';
import '../entity/search_entity.dart';
import '../entity/top_rated_entity.dart';
import '../entity/trending_entity.dart';

abstract class MovieRepository {
  Future<Result<TrendingEntity>> getTrendingMovies();
  Future<Result<NowPlayingEntity>> getNowPlayingMovies();
  Future<Result<TopRatedEntity>> getTopRatedMovies();
  Future<Result<SearchMovieEntity>> searchMovies(String query);
}