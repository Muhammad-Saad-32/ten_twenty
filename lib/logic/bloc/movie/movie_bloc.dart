import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ten_twenty/domain/entities/movie.dart';
import 'package:ten_twenty/domain/repos/movie_repo.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_event.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_state.dart';
import 'package:stream_transform/stream_transform.dart';
EventTransformer<T> debounce<T>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  final MovieRepository repository;
  late List<Movie> _cachedUpcomingMovies = []; // Persists the main list

  MoviesBloc(this.repository) : super(MoviesInitial()) {

    // Page 1: Main Watch List
    on<FetchUpcomingMovies>((event, emit) async {
      if (_cachedUpcomingMovies.isNotEmpty) {
        emit(MoviesLoaded(_cachedUpcomingMovies));
        return;
      }

      emit(MoviesLoading());
      try {
        _cachedUpcomingMovies = await repository.getUpcomingMovies();
        emit(MoviesLoaded(_cachedUpcomingMovies));
      } catch (e) {
        emit(MoviesError("Failed to load movies"));
      }
    });
    // Page 2: Activate Search Overlay
    on<ActivateSearchEvent>((event, emit) => emit(SearchCategoryState()));

    // Page 3: Search Results with Debounce (Requirement: Utilizing Streams)
    on<SearchMoviesEvent>(
      _onSearchMovies,
      transformer: debounce(const Duration(milliseconds: 500)),
    );
  }

  Future<void> _onSearchMovies(SearchMoviesEvent event, Emitter<MoviesState> emit) async {
    if (event.query.isEmpty) {
      emit(SearchCategoryState());
      return;
    }
    emit(MoviesLoading()); // In a real app, maybe use a "Searching" state
    try {
      final results = await repository.searchMovies(event.query);
      emit(SearchResultsState(results));
    } catch (e) {
      emit(MoviesError("No results found"));
    }
  }
}