import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:inshorts_movies_app/features/movies/data/models/movie_result_adapter.dart';

import '../../../../core/hive/hive_manager.dart';
import '../../../../core/hive/hive_boxes.dart';
import '../../../../core/results.dart';
import '../../domain/entity/now_playing_entity.dart';
import '../../domain/entity/search_entity.dart';
import '../../domain/entity/top_rated_entity.dart';
import '../../domain/entity/trending_entity.dart';
import '../../domain/repositiory/movie_repository.dart';
import '../endpoint/movie_endpoint.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieEndpoint _endpoint;
  final HiveManager _hiveManager;

  MovieRepositoryImpl(this._endpoint, this._hiveManager);

  /// ---------------------- TRENDING MOVIES ----------------------
  @override
  Future<Result<TrendingEntity>> getTrendingMovies() async {
    final box = await _hiveManager.getBox<MovieResultHive>(HiveBoxes.trending);

    try {
      final response = await _endpoint.getTrendingMovies();
      final entity = TrendingEntity.fromModel(response);
      await _cacheMovies(box, entity.toHiveList());
      return Result.success(entity);
    } on DioException catch (e) {
      if (_isNetworkError(e) && box.isNotEmpty) {
        if (kDebugMode) print('⚡ Using cached trending movies');
        return Result.success(TrendingEntity.fromHive(box.values.toList()));
      }
      return handleError(e);
    }
  }

  /// ---------------------- NOW PLAYING MOVIES ----------------------
  @override
  Future<Result<NowPlayingEntity>> getNowPlayingMovies() async {
    final box = await _hiveManager.getBox<MovieResultHive>(HiveBoxes.nowPlaying);

    try {
      final response = await _endpoint.getNowPlayingMovies();
      final entity = NowPlayingEntity.fromModel(response);
      await _cacheMovies(box, entity.toHiveList());
      return Result.success(entity);
    } on DioException catch (e) {
      if (_isNetworkError(e) && box.isNotEmpty) {
        if (kDebugMode) print('⚡ Using cached now playing movies');
        return Result.success(NowPlayingEntity.fromHive(box.values.toList()));
      }
      return handleError(e);
    }
  }

  /// ---------------------- TOP RATED MOVIES ----------------------
  @override
  Future<Result<TopRatedEntity>> getTopRatedMovies() async {
    final box = await _hiveManager.getBox<MovieResultHive>(HiveBoxes.topRated);

    try {
      final response = await _endpoint.getTopRatedMovies();
      final entity = TopRatedEntity.fromModel(response);
      await _cacheMovies(box, entity.toHiveList());
      return Result.success(entity);
    } on DioException catch (e) {
      if (_isNetworkError(e) && box.isNotEmpty) {
        if (kDebugMode) print('⚡ Using cached top rated movies');
        return Result.success(TopRatedEntity.fromHive(box.values.toList()));
      }
      return handleError(e);
    }
  }

  /// ---------------------- SEARCH MOVIES ----------------------
  @override
  Future<Result<SearchMovieEntity>> searchMovies(String query) async {
    final box = await _hiveManager.getBox<MovieResultHive>(HiveBoxes.search);

    try {
      final response = await _endpoint.searchMovies(query: query);
      final entity = SearchMovieEntity.fromModel(response);
      await _cacheMovies(box, entity.toHiveList());
      return Result.success(entity);
    } on DioException catch (e) {
      if (_isNetworkError(e) && box.isNotEmpty) {
        if (kDebugMode) print('⚡ Using cached search results');
        return Result.success(SearchMovieEntity.fromHive(box.values.toList()));
      }
      return handleError(e);
    }
  }

  /// ---------------------- PRIVATE HELPERS ----------------------
  Future<void> _cacheMovies(Box<MovieResultHive> box, List<MovieResultHive> movies) async {
    await box.clear();
    await box.addAll(movies);
  }

  bool _isNetworkError(DioException e) {
    return e.type == DioExceptionType.connectionError || e.error is SocketException;
  }
}
