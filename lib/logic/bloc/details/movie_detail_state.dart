import '../../../domain/entities/movie.dart';
import '../../../domain/entities/movie_video.dart';

abstract class DetailsState {
  const DetailsState();
}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}

class DetailsLoaded extends DetailsState {
  final Movie movie;
  final List<MovieVideo> videos;

  const DetailsLoaded({
    required this.movie,
    required this.videos,
  });
}

class DetailsError extends DetailsState {
  final String message;
  const DetailsError(this.message);
}