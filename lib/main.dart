import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ten_twenty/data/repos/movie_repo_impl.dart';
import 'package:ten_twenty/domain/repos/movie_repo.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_bloc.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_event.dart';
import 'core/router/app_router.dart';
import 'logic/bloc/navigation/navigation_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: "api_key.env");
  final movieRepository = MovieRepositoryImpl();

  runApp(
    RepositoryProvider<MovieRepository>(
      create: (context) => movieRepository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => NavigationBloc()),
          BlocProvider(
            create: (context) => MoviesBloc(movieRepository)..add(FetchUpcomingMovies()),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NavigationBloc()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Ten Twenty',
        theme: ThemeData(
          fontFamily: 'Poppins',
          useMaterial3: true,
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}