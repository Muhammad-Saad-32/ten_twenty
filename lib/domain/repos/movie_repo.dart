
import 'package:ten_twenty/domain/entities/movie.dart';
import 'package:ten_twenty/domain/entities/movie_image.dart';
import 'package:ten_twenty/domain/entities/movie_video.dart';

abstract class MovieRepository {
  Future<List<Movie>> getUpcomingMovies();
  Future<Movie> getMovieDetails(int movieId);
  Future<List<MovieVideo>> getMovieVideos(int movieId);
  Future<List<MovieImage>> getMovieImages(int movieId);
  Future<List<Movie>> searchMovies(String query);

}