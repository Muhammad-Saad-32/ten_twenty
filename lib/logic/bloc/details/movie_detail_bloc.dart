import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ten_twenty/domain/entities/movie.dart';
import 'package:ten_twenty/domain/entities/movie_image.dart';
import 'package:ten_twenty/domain/entities/movie_video.dart';
import 'package:ten_twenty/domain/repos/movie_repo.dart';
import 'package:ten_twenty/logic/bloc/details/movie_detail_event.dart';
import 'package:ten_twenty/logic/bloc/details/movie_detail_state.dart';

class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  final MovieRepository repository;

  DetailsBloc(this.repository) : super(DetailsInitial()) {
    on<FetchDetailsEvent>(_onFetchDetails);
  }


  Future<void> _onFetchDetails(
      FetchDetailsEvent event,
      Emitter<DetailsState> emit,
      ) async {
    emit(DetailsLoading());
    try {
      // 1. Fetch details, videos, AND images concurrently for better performance
      final results = await Future.wait([
        repository.getMovieDetails(event.id),
        repository.getMovieVideos(event.id),
        repository.getMovieImages(event.id), // ADDED THIS
      ]);

      final movie = results[0] as Movie;
      final videos = results[1] as List<MovieVideo>;
      final images = results[2] as List<MovieImage>; // You can use this for a gallery later

      // Update your state to include the fetched images if needed
      emit(DetailsLoaded(movie: movie, videos: videos));
    } catch (e) {
      emit(DetailsError("Could not load details: ${e.toString()}"));
    }
  }
}