import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/movie_bloc.dart';
import '../bloc/movie_event.dart';
import '../bloc/movie_state.dart';
import '../widgets/search_bar_section.dart';
import '../widgets/search_result_section.dart';
import '../widgets/trending_section.dart';
import '../widgets/now_playing_section.dart';
import '../widgets/top_rated_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    final bloc = context.read<MovieBloc>();
    bloc.add(LoadTrendingMovies());
    bloc.add(LoadNowPlayingMovies());
    bloc.add(LoadTopRatedMovies());

    _searchController.addListener(() {
      final query = _searchController.text.trim();
      if (_debounce?.isActive ?? false) _debounce!.cancel();
      _debounce = Timer(const Duration(milliseconds: 200), () {
        if (query.isNotEmpty) {
          bloc.add(SearchMovies(query));
        } else {
          bloc.add(ClearSearch());
        }
      });
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MovieBloc>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () => Navigator.pushNamed(context, '/bookmarks'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          bloc.add(LoadTrendingMovies());
          bloc.add(LoadNowPlayingMovies());
          bloc.add(LoadTopRatedMovies());
        },
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              automaticallyImplyLeading: false,
              title: SearchBarSection(controller: _searchController),
            ),
            BlocBuilder<MovieBloc, MovieState>(
              builder: (context, state) {

                if(state.isLoading){
                  return  SliverToBoxAdapter(child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator(),),
                  ),);
                }
                if (_searchController.text.isNotEmpty &&
                    state.searchResults != null) {
                  return SliverToBoxAdapter(
                      child: SearchResultsSection(state.searchResults!));
                }
                return SliverList(
                  delegate: SliverChildListDelegate([
                    TrendingSection(movies: state.trending?.movies ?? []),
                    NowPlayingSection(movies: state.nowPlaying?.movies ?? []),
                    TopRatedSection(movies: state.topRated?.movies ?? []),
                  ]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
