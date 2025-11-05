import 'package:equatable/equatable.dart';
import '../../domain/entity/movie_entity.dart';

abstract class MovieEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ClearSearch extends MovieEvent {}

class LoadTrendingMovies extends MovieEvent {}
class LoadNowPlayingMovies extends MovieEvent {}
class LoadTopRatedMovies extends MovieEvent {}
class SearchMovies extends MovieEvent {
  final String query;
  SearchMovies(this.query);
  @override
  List<Object?> get props => [query];
}
class ToggleBookmark extends MovieEvent {
  final MovieEntity movie;
  ToggleBookmark(this.movie);
  @override
  List<Object?> get props => [movie];
}
