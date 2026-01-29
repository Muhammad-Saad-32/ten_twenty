// States
import 'package:ten_twenty/domain/entities/movie.dart';

abstract class MoviesState {}
class MoviesInitial extends MoviesState {}
class MoviesLoading extends MoviesState {}
class MoviesLoaded extends MoviesState {
  final List<Movie> movies;
  MoviesLoaded(this.movies);
}
class MoviesError extends MoviesState {
  final String message;
  MoviesError(this.message);
}
class SearchCategoryState extends MoviesState {} // State for Screen 2
class SearchResultsState extends MoviesState {   // State for Screen 3
  final List<Movie> results;
  SearchResultsState(this.results);
}