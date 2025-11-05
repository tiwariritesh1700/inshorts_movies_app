import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/dependency/service_locator.dart';
import '../../../../core/hive/hive_boxes.dart';
import '../../../../core/hive/hive_manager.dart';
import '../../data/models/movie_result_adapter.dart';
import '../../domain/entity/now_playing_entity.dart';
import '../../domain/entity/top_rated_entity.dart';
import '../../domain/entity/trending_entity.dart';
import '../../domain/entity/search_entity.dart';
import '../../domain/usecase/movie_usecase.dart';
import '../../../../core/results.dart';
import 'movie_event.dart';
import 'movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieUseCase _useCase;

  MovieBloc(this._useCase) : super(const MovieState()) {
    on<LoadTrendingMovies>(_onTrending);
    on<LoadNowPlayingMovies>(_onNowPlaying);
    on<LoadTopRatedMovies>(_onTopRated);
    on<SearchMovies>(_onSearch);
    on<ToggleBookmark>(_onBookmark);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onTrending(
      LoadTrendingMovies event,
      Emitter<MovieState> emit,
      ) async {
    emit(state.copyWith(isLoading: true));
    final hive = sl<HiveManager>();
    final box = await hive.getBox<MovieResultHive>(HiveBoxes.trending);


    final res = await _useCase.getTrendingMovies();

    if (res is Success<TrendingEntity>) {
      await box.clear();
      await box.addAll(res.data.toHiveList());
      emit(state.copyWith(trending: res.data, hasError: false));
    } else {
      emit(state.copyWith(hasError: true));
    }
  }

  Future<void> _onNowPlaying(
      LoadNowPlayingMovies event,
      Emitter<MovieState> emit,
      ) async {
    emit(state.copyWith(isLoading: true));

    final hive = sl<HiveManager>();
    final box = await hive.getBox<MovieResultHive>(HiveBoxes.nowPlaying);

    final res = await _useCase.getNowPlayingMovies();

    if (res is Success<NowPlayingEntity>) {
      await box.clear();
      await box.addAll(res.data.toHiveList());
      emit(state.copyWith(nowPlaying: res.data, hasError: false));
    } else {
      emit(state.copyWith(hasError: true));
    }
  }

  Future<void> _onTopRated(
      LoadTopRatedMovies event,
      Emitter<MovieState> emit,
      ) async {
    emit(state.copyWith(isLoading: true));

    final hive = sl<HiveManager>();
    final box = await hive.getBox<MovieResultHive>(HiveBoxes.topRated);



    final res = await _useCase.getTopRatedMovies();

    if (res is Success<TopRatedEntity>) {
      await box.clear();
      await box.addAll(res.data.toHiveList());
      emit(state.copyWith(topRated: res.data, hasError: false));
    } else {
      emit(state.copyWith(hasError: true));
    }
  }

  Future<void> _onSearch(
      SearchMovies event,
      Emitter<MovieState> emit,
      ) async {
    emit(state.copyWith(isLoading: true));
    final res = await _useCase.searchMovies(event.query);

    if (res is Success<SearchMovieEntity>) {
      emit(state.copyWith(searchResults: res.data, isLoading: false));
    } else {
      emit(state.copyWith(isLoading: false, hasError: true));
    }
  }

  Future<void> _onBookmark(
      ToggleBookmark event,
      Emitter<MovieState> emit,
      ) async {
    final hive = sl<HiveManager>();
    final box = await hive.getBox<MovieResultHive>(HiveBoxes.favorites);

    final exists = box.values.any((m) => m.id == event.movie.id);
    if (exists) {
      final key = box.keys
          .firstWhere((k) => box.get(k)?.id == event.movie.id, orElse: () => null);
      if (key != null) await box.delete(key);
    } else {
      await box.add(event.movie.toHiveModel());
    }
  }

  Future<void> _onClearSearch(
      ClearSearch event,
      Emitter<MovieState> emit,
      ) async {
    emit(state.copyWith(searchResults: null));
  }
}
