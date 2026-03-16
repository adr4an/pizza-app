import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get_it/get_it.dart';
import 'package:pizza_app/core/helper/connection_helper.dart';
import 'package:pizza_app/features/auth/data/datasources/remote/auth_service.dart';
import 'package:pizza_app/features/auth/data/repositories/auth_impl.dart';
import 'package:pizza_app/features/auth/presentation/bloc/auth_provider/auth_bloc.dart';
import 'package:pizza_app/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:pizza_app/features/auth/presentation/bloc/register/register_bloc.dart';
import 'package:pizza_app/features/home/data/datasources/local/pizza_hive_service.dart';
import 'package:pizza_app/features/home/data/repositories/firebase_repo_impl.dart';
import 'package:pizza_app/features/home/data/repositories/hive_db_impl.dart';
import 'package:pizza_app/features/home/presentation/bloc/get_pizza/get_pizza_bloc.dart';

GetIt di = GetIt.instance;

Future<void> setUpDi() async {
  // Helpers
  di.registerSingleton(InternetConnectionHelper());

  // Auth
  di.registerSingleton(AuthDBService(firebaseAuth: FirebaseAuth.instance));
  di.registerSingleton(FirebaseAuthImpl(authService: di<AuthDBService>()));

  // Hive
  await Hive.initFlutter();
  di.registerSingleton(PizzaHiveService());
  await di<PizzaHiveService>().registerAdapter();

  // Home
  di.registerSingleton(FirebaseRepoImpl());
  di.registerSingleton(HomeDbImpl(
    localProvider: di<PizzaHiveService>(),
    firebaseRepo: di<FirebaseRepoImpl>(),
  ));

  // Blocs
  di.registerFactory(() => LoginBloc(di<FirebaseAuthImpl>()));
  di.registerFactory(() => RegisterBloc(di<FirebaseAuthImpl>()));
  di.registerFactory(() => AuthBloc(userRepo: di<FirebaseAuthImpl>()));
  di.registerFactory(() => GetPizzaBloc(di<HomeDbImpl>()));
}
