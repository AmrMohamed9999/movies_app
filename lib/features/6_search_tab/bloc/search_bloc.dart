import 'dart:async';
import 'package:bloc/bloc.dart';
import '../../../core/models/movie.dart';
import '../../../core/api/api_service.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final ApiService apiService;
  Timer? _debounce;

  SearchBloc({required this.apiService}) : super(SearchInitial()) {
    on<SearchTextChanged>(_onSearchTextChanged);
  }

  void _onSearchTextChanged(
      SearchTextChanged event, Emitter<SearchState> emit) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final query = event.query.trim();
      if (query.isEmpty) {
        emit(SearchInitial());
        return;
      }

      emit(SearchLoading());

      try {
        final movies = await apiService.searchMovies(query);
        if (movies.isEmpty) {
          emit(SearchEmpty());
        } else {
          emit(SearchSuccess(movies: movies));
        }
      } catch (e) {
        emit(SearchError(message: e.toString()));
      }
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
