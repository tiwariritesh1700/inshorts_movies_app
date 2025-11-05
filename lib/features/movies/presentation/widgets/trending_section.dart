import 'package:flutter/material.dart';
import '../widgets/movie_horizontal_list.dart';
import '../../domain/entity/movie_entity.dart';

class TrendingSection extends StatelessWidget {
  final List<MovieEntity> movies;
  const TrendingSection({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();
    return MovieHorizontalList(
      title: "Trending",
      movies: movies,
      onMovieTap: (m) =>
          Navigator.pushNamed(context, '/detail', arguments: m),
    );
  }
}
