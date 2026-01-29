import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ten_twenty/data/data_source/local/app_database.dart';
import 'package:ten_twenty/data/data_source/movie_local/movie_local_data.dart';
import 'package:ten_twenty/data/repos/movie_repo_impl.dart';
import 'package:ten_twenty/domain/repos/movie_repo.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_bloc.dart';
import 'package:ten_twenty/logic/bloc/movie/movie_event.dart';
import 'core/router/app_router.dart';
import 'logic/bloc/navigation/navigation_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: "api_key.env");

  final appDatabase = AppDatabase();
  final movieLocalDataSource = MovieLocalDataSourceImpl(appDatabase);
  final movieRepo = MovieRepositoryImpl(localDataSource: movieLocalDataSource);

  runApp(
    RepositoryProvider<MovieRepository>.value(
      value: movieRepo,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => NavigationBloc()),
          BlocProvider(
            create: (context) => MoviesBloc(movieRepo)..add(FetchUpcomingMovies()),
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