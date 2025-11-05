import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../core/network/api_constants.dart';
import '../models/now_playing_response.dart';
import '../models/search_response.dart';
import '../models/top_rated_response.dart';
import '../models/trending_response.dart';

part 'movie_endpoint.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class MovieEndpoint {
  factory MovieEndpoint(Dio dio, {String baseUrl}) = _MovieEndpoint;

  @GET(ApiConstants.trendingAllDay)
  Future<TrendingResponse> getTrendingMovies({
    @Query("language") String language = "en-US",
  });

  @GET(ApiConstants.nowPlayingMovies)
  Future<NowPlayingResponse> getNowPlayingMovies({
    @Query("language") String language = "en-US",
    @Query("page") int page = 1,
  });

  @GET(ApiConstants.topRatedMovies)
  Future<TopRatedResponse> getTopRatedMovies({
    @Query("language") String language = "en-US",
    @Query("page") int page = 1,
  });

  @GET(ApiConstants.searchMovie)
  Future<SearchResponse> searchMovies({
    @Query("query") required String query,
    @Query("include_adult") bool includeAdult = false,
    @Query("language") String language = "en-US",
    @Query("page") int page = 1,
  });
}
