import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:inshorts_movies_app/features/movies/domain/entity/movie_entity.dart';
import 'package:inshorts_movies_app/core/network/api_constants.dart';

/// A reusable horizontal movie list widget
/// Supports loading, empty, and error states gracefully
class MovieHorizontalList extends StatelessWidget {
  final String title;
  final List<MovieEntity> movies;
  final bool isLoading;
  final String? error;
  final VoidCallback? onRetry;
  final Function(MovieEntity movie)? onMovieTap;

  const MovieHorizontalList({
    super.key,
    required this.title,
    required this.movies,
    this.isLoading = false,
    this.error,
    this.onRetry,
    this.onMovieTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(left: 12, top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),

          /// State-based content
          SizedBox(
            height: 180,
            child: Builder(
              builder: (_) {
                if (isLoading) {
                  return _buildLoadingList();
                } else if (error != null) {
                  return _buildErrorState(context);
                } else if (movies.isEmpty) {
                  return _buildEmptyState();
                } else {
                  return _buildMovieList(context);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Horizontal shimmer loader
  Widget _buildLoadingList() {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: 6,
      separatorBuilder: (_, __) => const SizedBox(width: 10),
      itemBuilder: (_, __) => Container(
        width: 130,
        decoration: BoxDecoration(
          color: Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  /// Error State with retry
  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            error ?? "Something went wrong.",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.redAccent,
            ),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text("Retry"),
            ),
          ],
        ],
      ),
    );
  }

  /// Empty State (no movies)
  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        "No movies found.",
        style: TextStyle(color: Colors.white70),
      ),
    );
  }

  /// Main movie list (successful state)
  Widget _buildMovieList(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: movies.length,
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemBuilder: (context, index) {
        final movie = movies[index];
        final imageUrl = movie.posterPath != null
            ? ApiConstants.imageBaseUrl + movie.posterPath!
            : null;

        return GestureDetector(
          onTap: () => onMovieTap?.call(movie),
          child: SizedBox(
            width: 130,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Poster
                SizedBox(
                  height: 180,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(
                      aspectRatio: 2 / 3,
                      child: imageUrl != null
                          ? CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (_, __) =>
                            Container(color: Colors.grey.shade900),
                        errorWidget: (_, __, ___) => Container(
                          color: Colors.grey.shade800,
                          child: const Icon(Icons.broken_image,
                              color: Colors.white54),
                        ),
                      )
                          : Container(
                        color: Colors.grey.shade800,
                        child: const Icon(Icons.broken_image,
                            color: Colors.white54),
                      ),
                    ),
                  ),
                ),



              ],
            ),
          ),
        );
      },
    );
  }
}
