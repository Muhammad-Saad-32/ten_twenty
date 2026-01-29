import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ten_twenty/presentation/screens/main_wraper.dart';
import 'package:ten_twenty/presentation/screens/movie_detail_screen.dart';
import 'package:ten_twenty/presentation/screens/search_page.dart';
import '../../presentation/screens/dashboard_screen.dart';
import '../../presentation/screens/watch_screen.dart';
import '../../presentation/screens/media_library_screen.dart';
import '../../presentation/screens/more_screen.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    initialLocation: '/watch',
    navigatorKey: _rootNavigatorKey,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainWrapper(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/', builder: (context, state) => const DashboardScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/watch', builder: (context, state) => const WatchScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/media', builder: (context, state) => const MediaLibraryScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/more', builder: (context, state) => const MoreScreen())],
          ),
        ],
      ),

      GoRoute(
        path: '/movie-details/:movieId',
        name: 'movieDetails',
        builder: (context, state) {
          // Extract the ID from the path parameters
          final movieId = int.parse(state.pathParameters['movieId']!);
          return MovieDetailScreen(movieId: movieId);
        },
      ),

      GoRoute(
        path: '/search',
        name: 'search',
        builder: (context, state) => const SearchPage(), // New dedicated page
      ),
    ],
  );
}