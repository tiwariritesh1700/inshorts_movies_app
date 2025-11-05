import 'package:flutter/material.dart';
import '../../../../core/dependency/service_locator.dart';
import '../../../../core/hive/hive_boxes.dart';
import '../../../../core/hive/hive_manager.dart';
import '../../data/models/movie_result_adapter.dart';
import 'movie_detail_page.dart';
import '../../../movies/domain/entity/movie_entity.dart';

class BookmarkPage extends StatefulWidget {
  const BookmarkPage({super.key});

  @override
  State<BookmarkPage> createState() => _BookmarkPageState();
}

class _BookmarkPageState extends State<BookmarkPage> {
  List<MovieEntity> bookmarks = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final box = await sl<HiveManager>().getBox<MovieResultHive>(HiveBoxes.favorites);
    setState(() {
      bookmarks =
          box.values.map((e) => MovieEntity.fromHiveModel(e)).toList(growable: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bookmarks")),
      body: ListView.builder(
        itemCount: bookmarks.length,
        itemBuilder: (_, i) {
          final m = bookmarks[i];
          return ListTile(
            leading: Image.network(
                'https://image.tmdb.org/t/p/w200${m.posterPath ?? ''}',
                width: 60,
                fit: BoxFit.cover),
            title: Text(m.title ?? ''),
            subtitle: Text(
              m.overview ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => MovieDetailPage(movie: m)),
            ),
          );
        },
      ),
    );
  }
}
