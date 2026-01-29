import '../../domain/entities/movie.dart';

class MovieModel extends Movie {
  const MovieModel({
    required super.id,
    required super.title,
    required super.posterPath,
    required super.backdropPath,
    required super.releaseDate,
    required super.overview,
    required super.genreNames,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    List<String> genres = [];
    if (json['genres'] != null) {
      genres = (json['genres'] as List)
          .map((g) => g['name'].toString())
          .toList();
    }
    return MovieModel(
      id: json['id'],
      title: json['title'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      releaseDate: json['release_date'] ?? '',
      overview: json['overview'] ?? '',
      genreNames: genres,
    );
  }
  String get fullPosterPath => 'https://image.tmdb.org/t/p/w500$posterPath';
}