import 'package:hive_flutter/hive_flutter.dart';
import '../../features/movies/data/models/movie_result_adapter.dart';
import 'hive_boxes.dart';

class HiveManager {
  static bool _initialized = false;
  final Map<String, Box> _openedBoxes = {};

  Future<void> init() async {
    if (_initialized) return;

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(MovieResultHiveAdapter());
    }

    await _openAndTrack<MovieResultHive>(HiveBoxes.trending);
    await _openAndTrack<MovieResultHive>(HiveBoxes.nowPlaying);
    await _openAndTrack<MovieResultHive>(HiveBoxes.topRated);
    await _openAndTrack<MovieResultHive>(HiveBoxes.search);
    await _openAndTrack<MovieResultHive>(HiveBoxes.favorites);

    _initialized = true;
  }

  Future<void> _openAndTrack<T>(String boxName) async {
    if (!_openedBoxes.containsKey(boxName)) {
      final box = await Hive.openBox<T>(boxName);
      _openedBoxes[boxName] = box;
    }
  }

  Future<Box<T>> getBox<T>(String boxName) async {
    if (_openedBoxes.containsKey(boxName)) {
      return _openedBoxes[boxName] as Box<T>;
    }
    final box = await Hive.openBox<T>(boxName);
    _openedBoxes[boxName] = box;
    return box;
  }
}


