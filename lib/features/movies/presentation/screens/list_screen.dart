import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../them/cubit/them_cubit.dart';
import '../cubit/movie_cubit.dart';
import '../cubit/movie_state.dart';
import '../widget/movie_item.dart';
import 'detailsscreen.dart';


class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Infinite scroll: Load more when near bottom
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final state = context.read<MovieListCubit>().state;
      if (state is MovieListLoaded && state.hasMore) {
        context.read<MovieListCubit>().loadMoreMovies();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'),
        actions: [
          // Theme Toggle Button
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
        ],
      ),
      body: BlocConsumer<MovieListCubit, MovieListState>(
        listener: (context, state) {
          if (state is MovieListError && state.cachedMovies.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                action: SnackBarAction(
                  label: 'Retry',
                  onPressed: () {
                    context.read<MovieListCubit>().fetchMovies(refresh: true);
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is MovieListLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is MovieListError && state.cachedMovies.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<MovieListCubit>().fetchMovies(refresh: true);
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is MovieListLoaded || state is MovieListLoadingMore) {
            final movies = state is MovieListLoaded
                ? state.movies
                : (state as MovieListLoadingMore).currentMovies;
            final hasMore =
            state is MovieListLoaded ? state.hasMore : true;
            final isLoadingMore = state is MovieListLoadingMore;

            return RefreshIndicator(
              onRefresh: () async {
                await context.read<MovieListCubit>().refreshMovies();
              },
              child: ListView.separated(
                controller: _scrollController,
                itemCount: movies.length + 1, // +1 for load more button
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  if (index == movies.length) {
                    // Load More Button or Loading Indicator
                    if (isLoadingMore) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    if (hasMore) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Center(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<MovieListCubit>().loadMoreMovies();
                            },
                            child: const Text('Load More Movies'),
                          ),
                        ),
                      );
                    }

                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: Text(
                          'No more movies to load',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }

                  final movie = movies[index];
                  return MovieListItem(
                    movie: movie,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MovieDetailsScreen(movie: movie),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}