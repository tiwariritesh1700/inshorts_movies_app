import '../models/movie_result.dart';
import 'movie_result_adapter.dart';

extension MovieResultMapper on MovieResult {
  MovieResultHive toHive() => MovieResultHive(
    id: id ?? 0,
    title: title ?? '',
    posterPath: posterPath ?? '',
    overview: overview ?? '',
    voteAverage: voteAverage ?? 0.0,
  );
}
