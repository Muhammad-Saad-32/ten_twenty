import 'package:drift/drift.dart';
import 'package:ten_twenty/data/data_source/local/app_database.dart';
import '../../models/movie_model.dart';

abstract class MovieLocalDataSource {
  Future<List<MovieModel>> getCachedMovies();
  Future<void> cacheMovies(List<MovieModel> movies);
}

class MovieLocalDataSourceImpl implements MovieLocalDataSource {
  final AppDatabase database;
  MovieLocalDataSourceImpl(this.database);

  @override
  Future<List<MovieModel>> getCachedMovies() async {
    final rows = await database.select(database.movies).get();
    return rows.map((row) => MovieModel(
      id: row.id,
      title: row.title,
      overview: row.overview,
      posterPath: row.posterPath ?? '',
      releaseDate: row.releaseDate,
      backdropPath: '',
      genreNames: []
    )).toList();
  }

  @override
  Future<void> cacheMovies(List<MovieModel> movies) async {
    await database.batch((batch) {
      batch.insertAll(
        database.movies,
        movies.map((m) => MoviesCompanion.insert(
          id: Value(m.id),
          title: m.title,
          overview: m.overview,
          posterPath: Value(m.posterPath),
          releaseDate: m.releaseDate,
        )),
        mode: InsertMode.insertOrReplace,
      );
    });
  }
}