import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/search_bloc.dart';
import '../bloc/search_state.dart';
import '../../../core/models/movie.dart';
import 'movie_card.dart';

class SearchResultsList extends StatelessWidget {
  const SearchResultsList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        if (state is SearchInitial) {
          return const Center(
            child: Text(
              "Start typing to search...",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        if (state is SearchLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is SearchEmpty) {
          return const Center(
            child: Text(
              "No results found.",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        if (state is SearchError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(fontSize: 16, color: Colors.red),
            ),
          );
        }

        if (state is SearchSuccess) {
          final List<Movie> movies = state.movies;

          return GridView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: movies.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1 / 1.5,
            ),
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCard(
                posterPath: movie.poster,
                rating: movie.rating,
                onTap: () {

                },
              );
            },
          );
        }


        return const SizedBox();
      },
    );
  }
}
