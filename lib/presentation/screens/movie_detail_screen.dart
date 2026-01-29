import 'package:ten_twenty/core/api/api_client.dart';
import 'package:ten_twenty/core/constants/app_colors.dart';
import 'package:ten_twenty/data/models/movie_model.dart';
import 'package:ten_twenty/presentation/widgets/custom_button.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ten_twenty/domain/repos/movie_repo.dart';
import 'package:ten_twenty/logic/bloc/details/movie_detail_bloc.dart';
import 'package:ten_twenty/logic/bloc/details/movie_detail_event.dart';
import 'package:ten_twenty/logic/bloc/details/movie_detail_state.dart';

class MovieDetailScreen extends StatelessWidget {
  final int movieId;
  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    // We create the BLoC HERE, not in main.dart
    return BlocProvider(
      create: (providerContext) => DetailsBloc(
        RepositoryProvider.of<MovieRepository>(context),
      )..add(FetchDetailsEvent(movieId)),
      child: Scaffold(
        body: BlocBuilder<DetailsBloc, DetailsState>(
          builder: (context, state) {
            if (state is DetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DetailsLoaded) {
              return _buildDetailUI(context, state);
            } else if (state is DetailsError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

Widget _buildDetailUI(BuildContext context, DetailsLoaded state) {
  final movie = state.movie;
  final trailerKey = state.videos.isNotEmpty ? state.videos.first.key : '';
  final String backdropPath = state.movie.backdropPath;
  final String imageUrl = "${DioClient.baseUrlImages}$backdropPath";
  return SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Image Backdrop (Exact Height from Design)
        Stack(
          children: [
            Image.network(
              imageUrl,
              height: 400, // Fixed height to match design proportions
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(height: 400, color: Colors.grey),
            ),
            // "In Theaters" Overlay Text
            Positioned(
              bottom: 80,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  "In Theaters ${movie.releaseDate}",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            // Buttons Section
            Positioned(
              bottom: 20,
              left: 60,
              right: 60,
              child: Column(
                children: [
                  CustomButton(
                    text: "Get Tickets",
                    onTap: () {},
                    color: AppColors.skyBlue,
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: "Watch Trailer",
                    isOutline: true,
                    onTap: () => _playTrailer(context, trailerKey),
                  ),
                ],
              ),
            ),
          ],
        ),
        // 2. Genres and Overview Section
        Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Genres",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              // Dynamic Genre Chips
// Inside _buildDetailUI
              Wrap(
                spacing: 8,
                children: (movie as MovieModel).genreNames.isEmpty
                    ? [const Text("No genres available")] // Fallback
                    : (movie).genreNames.map((name) {
                        return _buildGenreChip(name, _getGenreColor(name));
                      }).toList(),
              ),
              const SizedBox(height: 30),
              const Text("Overview",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Divider(),
              const SizedBox(height: 10),
              Text(
                movie.overview,
                style: const TextStyle(color: AppColors.grey, height: 1.5),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

void _playTrailer(BuildContext context, String videoKey) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => YoutubePlayerBuilder(
        player: YoutubePlayer(
          controller: YoutubePlayerController(
            initialVideoId: videoKey,
            flags: const YoutubePlayerFlags(
              autoPlay: true, // Automatically start playback
              mute: false,
              forceHD: true,
            ),
          ),
          showVideoProgressIndicator: true,
          onEnded: (metaData) {
            Navigator.pop(context);
          },
        ),
        builder: (context, player) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Center(child: player),
          );
        },
      ),
    ),
  );
}

Widget _buildGenreChip(String label, Color color) {
  return Chip(
    label:
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
    backgroundColor: color,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    side: BorderSide.none,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  );
}

Color _getGenreColor(String name) {
  switch (name) {
    case 'Action':
      return AppColors.teal;
    case 'Thriller':
      return AppColors.pink;
    case 'Science Fiction':
      return AppColors.purple;
    case 'Adventure':
      return AppColors.mustard;
    default:
      return AppColors.grey;
  }
}
