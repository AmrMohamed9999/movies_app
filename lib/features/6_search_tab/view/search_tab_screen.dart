import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/6_search_tab/bloc/search_bloc.dart';
import 'package:movies_app/features/6_search_tab/bloc/search_event.dart';
import 'package:movies_app/features/6_search_tab/widgets/search_results_list.dart';
import 'package:movies_app/core/api/api_service.dart';

class SearchTabScreen extends StatelessWidget {
  const SearchTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(apiService: ApiService()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Search Movies'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search movies...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (query) {

                  context.read<SearchBloc>().add(SearchTextChanged(query));
                },
              ),
            ),
            const Expanded(
              child: SearchResultsList(),
            ),
          ],
        ),
      ),
    );
  }
}
