import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ten_twenty/core/constants/app_colors.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_bloc.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_state.dart';
import 'package:ten_twenty/presentation/widgets/movie_card.dart';
class WatchScreen extends StatelessWidget {
  const WatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Watch"),
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.pushNamed('search'), // Push to Page 2
          ),
        ],
      ),
      body: Container(
        color: AppColors.lightGrey,
        child: BlocBuilder<MoviesBloc, MoviesState>(
          builder: (context, state) {
            if (state is MoviesLoaded) {
              return ListView.builder(
                itemCount: state.movies.length,
                padding: const EdgeInsets.all(20),
                itemBuilder: (context, index) => MovieCard(movie: state.movies[index]),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}


