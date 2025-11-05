import 'package:flutter/material.dart';
import '../widgets/movie_horizontal_list.dart';
import '../../domain/entity/movie_entity.dart';

class TopRatedSection extends StatelessWidget {
  final List<MovieEntity> movies;
  const TopRatedSection({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: MovieHorizontalList(
        title: "Top Rated",
        movies: movies,
        onMovieTap: (m) =>
            Navigator.pushNamed(context, '/detail', arguments: m),
      ),
    );
  }
}
