import 'package:ten_twenty/core/api/api_client.dart';
import 'package:ten_twenty/domain/entities/movie_image.dart';
import 'package:ten_twenty/domain/entities/movie_video.dart';
import 'package:ten_twenty/domain/repos/movie_repo.dart';
import '../../domain/entities/movie.dart';
import '../models/movie_model.dart';

class MovieRepositoryImpl implements MovieRepository {
  final DioClient _client = DioClient();

  @override
  Future<List<Movie>> getUpcomingMovies() async {
    try {
      final response = await _client.dio.get('movie/upcoming');
      final List results = response.data['results'];
      return results.map((json) => MovieModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load movies');
    }
  }

  @override
  Future<Movie> getMovieDetails(int movieId) async {
    final response = await _client.dio.get('movie/$movieId');
    return MovieModel.fromJson(response.data);
  }

  @override
  Future<List<MovieVideo>> getMovieVideos(int movieId) async {
    final response = await _client.dio.get('movie/$movieId/videos');
    final List results = response.data['results'];

    return results.map((json) => MovieVideo(
      key: json['key'],
      site: json['site'],
      type: json['type'],
    )).toList();
  }


  @override
  Future<List<MovieImage>> getMovieImages(int movieId) async {
    // Use a clean Dio instance or ensure NO api_key is added to image URLs
    final response = await _client.dio.get('movie/$movieId/images');
    final List posters = response.data['posters'];

    return posters.map((json) => MovieImage(
      filePath: json['file_path'],
      aspectRatio: json['aspect_ratio'],
    )).toList();
  }


  @override
  Future<List<Movie>> searchMovies(String query) async {
    final response = await _client.dio.get(
      'search/movie',
      queryParameters: {'query': query},
    );
    final List results = response.data['results'];
    return results.map((json) => MovieModel.fromJson(json)).toList();
  }
}