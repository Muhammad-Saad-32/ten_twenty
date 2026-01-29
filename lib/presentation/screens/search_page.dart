import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ten_twenty/core/constants/app_colors.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_bloc.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_event.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_state.dart';
import 'package:ten_twenty/presentation/screens/search_home_view.dart';
import 'package:ten_twenty/presentation/screens/search_result_view.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Removes the default back button
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.lightGrey, // Light grey fill from Figma
            borderRadius: BorderRadius.circular(30), // Pill shape
          ),
          child: TextField(
            controller: _controller,
            autofocus: true,
            style: const TextStyle(color: Colors.black, fontSize: 14),
            decoration: InputDecoration(
              hintText: "TV shows, movies and more",
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: Colors.black, size: 22),
              suffixIcon: IconButton(
                icon: const Icon(Icons.close, color: Colors.black, size: 22),
                onPressed: () {
                  _controller.clear();
                  context.read<MoviesBloc>().add(FetchUpcomingMovies());
                  context.pop();
                },
              ),
              border: InputBorder.none, // Removes the underline
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
            ),
            // Pinpoint: Ensure logic is here for real-time searching
            onChanged: (query) {
              context.read<MoviesBloc>().add(SearchMoviesEvent(query));
            },
          ),
        ),
      ),
      body: Container(
        color: AppColors.lightGrey,
        child: BlocBuilder<MoviesBloc, MoviesState>(
          builder: (context, state) {
            if (_controller.text.isEmpty) return SearchHomeView();
            if (state is SearchResultsState) return SearchResultsView(results: state.results);
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }}