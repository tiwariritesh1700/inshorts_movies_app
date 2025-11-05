import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/network/api_constants.dart';
import '../../domain/entity/search_entity.dart';

class SearchResultsSection extends StatelessWidget {
  final SearchMovieEntity results;
  const SearchResultsSection(this.results, {super.key});

  @override
  Widget build(BuildContext context) {
    if (results.movies.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(24.0),
        child: Center(child: Text('No results found')),
      );
    }
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: results.movies.length,
      separatorBuilder: (_, __) =>
      const Divider(height: 1, color: Colors.white24),
      itemBuilder: (context, index) {
        final movie = results.movies[index];
        final imageUrl = movie.posterPath != null
            ? "${ApiConstants.imageBaseUrl}${movie.posterPath}"
            : null;
        return ListTile(
          leading: imageUrl != null
              ? CachedNetworkImage(
            imageUrl: imageUrl,
            width: 50,
            fit: BoxFit.cover,
          )
              : const Icon(Icons.movie),
          title: Text(movie.title),
          subtitle: Text(movie.releaseDate ?? 'No release date'),
          onTap: () =>
              Navigator.pushNamed(context, '/detail', arguments: movie),
        );
      },
    );
  }
}
