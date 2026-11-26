part of 'injection_container_main.dart';

final GetIt serviceLocator = GetIt.instance;

Future<void> initRz() async {
  await _initOnBoarding();
  await _initAuth();
}

Future<void> _initAuth() async {
  serviceLocator..registerFactory( () => AuthBloc(
      signIn: serviceLocator(),
      signUp: serviceLocator(),
      forgotPassword: serviceLocator(),
      updateUser: serviceLocator(), ),
  )
    ..registerLazySingleton( () => SignIn( serviceLocator() ) )
    ..registerLazySingleton( () => SignUp( serviceLocator() ) )
    ..registerLazySingleton( () => ForgotPassword( serviceLocator() ) )
    ..registerLazySingleton( () => UpdateUser( serviceLocator() ) )
    ..registerLazySingleton<AuthRepository>( () => AuthRepositoryImplementation( serviceLocator() ) )
    ..registerLazySingleton<AuthRemoteDataSource>( () => AuthRemoteDataSourceImplementation(
        authClient: serviceLocator(),
        cloudStoreClient: serviceLocator(),
        dbClient: serviceLocator() ) )
    ..registerLazySingleton(() => FirebaseAuth.instance)
    ..registerLazySingleton(() => FirebaseFirestore.instance)
    ..registerLazySingleton(() => FirebaseStorage.instance);
}

Future<void> _initOnBoarding() async {
  // Feature --> On Boarding
  // Business Logic
  final sPref = await SharedPreferences.getInstance();  //Here we initialize because 'SharedPreferences' future type.

  serviceLocator..registerFactory(
          () => OnBoardingCubit(
        cacheFirstTimer: serviceLocator(),
        checkIfUserIsFirstTimer: serviceLocator(),
      )
  )

  // serviceLocator.registerLazySingleton( () => CacheFirstTimer( serviceLocator() ) );
  // serviceLocator.registerLazySingleton( () => CheckIfUserIsFirstTimer( serviceLocator() ) );
  // serviceLocator.registerLazySingleton<OnBoardingRepository>( () => OnBoardingRepositoryImplementation( serviceLocator() ) );
  // serviceLocator.registerLazySingleton<OnBoardingLocalDataSource>( () => OnBoardingLocalDataSourceImplementation( serviceLocator() ) );
  // serviceLocator.registerLazySingleton( () => sPref );
  //Or:
    ..registerLazySingleton( () => CacheFirstTimer( serviceLocator() ) )
    ..registerLazySingleton( () => CheckIfUserIsFirstTimer( serviceLocator() ) )
    ..registerLazySingleton<OnBoardingRepository>( () => OnBoardingRepositoryImplementation( serviceLocator() ) )
    ..registerLazySingleton<OnBoardingLocalDataSource>( () => OnBoardingLocalDataSourceImplementation( serviceLocator() ) )
    ..registerLazySingleton( () => sPref );
}