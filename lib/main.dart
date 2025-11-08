import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:movie_app_flutter/them/app_them.dart';
import 'package:movie_app_flutter/them/cubit/them_cubit.dart';
import 'package:movie_app_flutter/them/cubit/them_state.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'features/movies/data/datasource/movielocaldatasource.dart';
import 'features/movies/data/datasource/movieremotedatasource.dart';
import 'features/movies/data/models/movie_model.dart';
import 'features/movies/data/repositories_impl/movierepositoryimpl.dart';
import 'features/movies/presentation/cubit/movie_cubit.dart';
import 'features/movies/presentation/screens/list_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(MovieModelAdapter());
  Hive.registerAdapter(CachedPageAdapter());
  await Hive.openBox<CachedPage>('movies_cache');
  await Hive.openBox('theme_box');

  // Initialize Sentry for error logging
  await SentryFlutter.init(
        (options) {
      options.dsn = 'https://f2e673ea106c92026ebe21e6a80b5fd3@o4510279219412992.ingest.us.sentry.io/4510279220658176'; // Replace with your Sentry DSN
      options.tracesSampleRate = 1.0;
      options.environment = 'development';

      // To switch to Firebase Crashlytics:
      // 1. Add firebase_crashlytics to pubspec.yaml
      // 2. Remove sentry_flutter
      // 3. Initialize Firebase: await Firebase.initializeApp();
      // 4. Update ErrorLogger to use FirebaseCrashlytics.instance
    },
    appRunner: () => runApp(const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize dependencies
    final remoteDataSource = MovieRemoteDataSource();
    final localDataSource = MovieLocalDataSource();
    final repository = MovieRepositoryImpl(
      remoteDataSource: remoteDataSource,
      localDataSource: localDataSource,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(),
        ),
        BlocProvider(
          create: (_) => MovieListCubit(repository: repository)..fetchMovies(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Movies App',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode,
            home: const MovieListScreen(),
          );
        },
      ),
    );
  }
}