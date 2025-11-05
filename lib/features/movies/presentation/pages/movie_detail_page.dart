import 'package:flutter/material.dart';
import '../../domain/entity/movie_entity.dart';
import '../bloc/movie_bloc.dart';
import '../bloc/movie_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieEntity movie;
  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MovieBloc>();
    return Scaffold(
      appBar: AppBar(title: Text(movie.title ?? '')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network('https://image.tmdb.org/t/p/w500${movie.posterPath}'),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(movie.title ?? '',
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(movie.overview ?? ''),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                        onPressed: () =>
                            bloc.add(ToggleBookmark(movie)),
                        icon: const Icon(Icons.bookmark_add),
                        label: const Text("Bookmark"))
                  ]),
            )
          ],
        ),
      ),
    );
  }
}
