import 'package:flutter/material.dart';
import 'package:inshorts_movies_app/features/movies/presentation/pages/movie_detail_page.dart';

import '../features/movies/domain/entity/movie_entity.dart';
import '../features/movies/presentation/pages/book_mark_page.dart';
import '../features/movies/presentation/pages/home_page.dart';
import '../features/movies/presentation/pages/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const home = '/home';
  static const detail = '/detail';
  static const bookmarks = '/bookmarks';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case detail:
        final movie = settings.arguments as MovieEntity;
        return MaterialPageRoute(builder: (_) => MovieDetailPage(movie: movie));
      case bookmarks:
        return MaterialPageRoute(builder: (_) => const BookmarkPage());
      default:
        return MaterialPageRoute(
            builder: (_) => const Scaffold(body: Center(child: Text('404'))));
    }
  }
}
