import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:pizza_app/features/auth/data/datasources/remote/auth_service.dart';
import 'package:pizza_app/features/auth/data/repositories/auth_impl.dart';
import 'package:pizza_app/features/auth/presentation/bloc/auth_provider/auth_bloc.dart';
import 'package:pizza_app/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:pizza_app/features/auth/presentation/bloc/register/register_bloc.dart';
import 'package:pizza_app/features/home/data/repositories/firebase_repo_impl.dart';
import 'package:pizza_app/features/home/presentation/bloc/get_pizza/get_pizza_bloc.dart';

GetIt di = GetIt.instance;

Future<void> setUpDi() async {
  // Registering the remote data source
  di.registerSingleton(AuthDBService(firebaseAuth: FirebaseAuth.instance));

  // Registering the repository
  di.registerSingleton(FirebaseAuthImpl(authService: di<AuthDBService>()));

  di.registerSingleton(FirebaseRepoImpl());

  //! Registering the blocs
  di.registerFactory(() => LoginBloc(di<FirebaseAuthImpl>()));

  di.registerFactory(() => RegisterBloc(di<FirebaseAuthImpl>()));

  di.registerFactory(() => AuthBloc(userRepo: di<FirebaseAuthImpl>()));

  di.registerFactory(() => GetPizzaBloc(di<FirebaseRepoImpl>()));

}
