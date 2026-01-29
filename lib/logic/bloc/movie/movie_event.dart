abstract class MoviesEvent {}
class FetchUpcomingMovies extends MoviesEvent {}
class ActivateSearchEvent extends MoviesEvent {} // Opens Screen 2
class SearchMoviesEvent extends MoviesEvent {
  final String query;
  SearchMoviesEvent(this.query);
}