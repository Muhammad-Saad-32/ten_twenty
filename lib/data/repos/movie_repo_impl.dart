import 'package:ten_twenty/core/api/api_client.dart';
import 'package:ten_twenty/data/data_source/movie_local/movie_local_data.dart';
import 'package:ten_twenty/data/models/movie_model.dart';
import 'package:ten_twenty/domain/entities/movie.dart';
import 'package:ten_twenty/domain/entities/movie_image.dart';
import 'package:ten_twenty/domain/entities/movie_video.dart';
import 'package:ten_twenty/domain/repos/movie_repo.dart';

class MovieRepositoryImpl implements MovieRepository {
  final DioClient _client = DioClient();
  final MovieLocalDataSource localDataSource; // Inject the Data Source
  MovieRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Movie>> getUpcomingMovies() async {
    try {
      final response = await _client.dio.get('movie/upcoming');
      final List results = response.data['results'];

      // Map to Models
      final List<MovieModel> remoteMovies =
      results.map((json) => MovieModel.fromJson(json)).toList();

      // Save to Local Data Source
      await localDataSource.cacheMovies(remoteMovies);

      return remoteMovies; // MovieModel is a Movie, so this works
    } catch (e) {
      // Fallback: Get from Local Data Source
      return await localDataSource.getCachedMovies();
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
      key: json['key'] ?? '',
      site: json['site'] ?? '',
      type: json['type'] ?? '',
    )).toList();
  }

  @override
  Future<List<MovieImage>> getMovieImages(int movieId) async {
    final response = await _client.dio.get('movie/$movieId/images');
    final List posters = response.data['posters'];

    return posters.map((json) => MovieImage(
      filePath: json['file_path'] ?? '',
      aspectRatio: (json['aspect_ratio'] as num?)?.toDouble() ?? 1.0,
    )).toList();
  }

  @override
  Future<List<Movie>> searchMovies(String query) async {
    final response = await _client.dio.get(
      'search/movie',
      queryParameters: {'query': query},
    );
    final List results = response.data['results'];

    // Note: Search results are usually not cached to keep DB size small
    return results.map((json) => MovieModel.fromJson(json)).toList();
  }
}