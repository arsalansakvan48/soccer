import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tornet/bloc/auth/auth_bloc.dart';
import 'package:tornet/bloc/live_matches/live_matches_bloc.dart';
import 'package:tornet/bloc/matches/matches_bloc.dart';
import 'package:tornet/repositories/auth_repository.dart';
import 'package:tornet/repositories/matches_repository.dart';
import 'package:tornet/services/network/network_client.dart';
import 'package:tornet/services/storage/local_storage_service.dart';
import 'package:tornet/services/websocket/websocket_service.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  final httpClient = http.Client();
  getIt.registerSingleton<http.Client>(httpClient);

  // Services
  getIt.registerLazySingleton<LocalStorageService>(
    () => LocalStorageService(getIt<SharedPreferences>()),
  );

  getIt.registerLazySingleton<NetworkClient>(
    () => NetworkClient(client: getIt<http.Client>()),
  );

  getIt.registerLazySingleton<WebSocketService>(
    () => WebSocketService(),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      getIt<NetworkClient>(),
      getIt<LocalStorageService>(),
    ),
  );

  getIt.registerLazySingleton<MatchesRepository>(
    () => MatchesRepository(getIt<NetworkClient>()),
  );

  // BLoCs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(getIt<AuthRepository>()),
  );

  getIt.registerFactory<MatchesBloc>(
    () => MatchesBloc(getIt<MatchesRepository>()),
  );

  getIt.registerFactory<LiveMatchesBloc>(
    () => LiveMatchesBloc(getIt<WebSocketService>()),
  );
}

