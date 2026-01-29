import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ten_twenty/data/models/movie_model.dart';
import 'package:ten_twenty/domain/entities/movie.dart';

class SearchResultsView extends StatelessWidget {
  final List<Movie> results;
  const SearchResultsView({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final movie = results[index] as MovieModel;
        return InkWell(
          onTap: () {
            debugPrint("Tapped");
            context.pushNamed('movieDetails', pathParameters: {'movieId': movie.id.toString()});
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    movie.fullPosterPath, // Uses your centralized logic
                    width: 130, height: 100, fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(width: 130, height: 100, color: Colors.grey),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(child: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold))),
                const Icon(Icons.more_horiz, color: Colors.blue),
              ],
            ),
          ),
        );
      },
    );
  }
}