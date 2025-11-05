import 'package:equatable/equatable.dart';
import '../../domain/entity/now_playing_entity.dart';
import '../../domain/entity/search_entity.dart';
import '../../domain/entity/top_rated_entity.dart';
import '../../domain/entity/trending_entity.dart';

class MovieState extends Equatable {
  final TrendingEntity? trending;
  final NowPlayingEntity? nowPlaying;
  final TopRatedEntity? topRated;
  final SearchMovieEntity? searchResults;

  final bool isLoading;
  final bool hasError;

  const MovieState({
    this.trending,
    this.nowPlaying,
    this.topRated,
    this.searchResults,
    this.isLoading = false,
    this.hasError = false,
  });

  MovieState copyWith({
    TrendingEntity? trending,
    NowPlayingEntity? nowPlaying,
    TopRatedEntity? topRated,
    SearchMovieEntity? searchResults,
    bool? isLoading,
    bool? hasError,
  }) {
    return MovieState(
      trending: trending ?? this.trending,
      nowPlaying: nowPlaying ?? this.nowPlaying,
      topRated: topRated ?? this.topRated,
      searchResults: searchResults,
      isLoading: isLoading ?? false,
      hasError: hasError ?? false,
    );
  }

  @override
  List<Object?> get props => [
    trending,
    nowPlaying,
    topRated,
    searchResults,
    isLoading,
    hasError,
  ];
}
