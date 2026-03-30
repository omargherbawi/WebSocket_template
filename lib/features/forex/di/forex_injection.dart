

import 'package:get_it/get_it.dart';

import '../data/datasources/forex_websocket_datasource.dart';
import '../data/repositories/forex_repository_impl.dart';
import '../domain/repositories/forex_repository.dart';
import '../domain/usecases/watch_forex_price_usecase.dart';
import '../presentation/cubit/forex_cubit.dart';



final getIt = GetIt.instance;

void setupInjection() {
  // DataSource
  getIt.registerLazySingleton<ForexWebSocketDataSource>(
    () => ForexWebSocketDataSource(
      url: 'wss://your-forex-server.com/prices',
    ),
  );

  // Repository
  getIt.registerLazySingleton<ForexRepository>(
    () => ForexRepositoryImpl(
      dataSource: getIt<ForexWebSocketDataSource>(),
    ),
  );

  // UseCase
  getIt.registerLazySingleton<WatchForexPriceUseCase>(
    () => WatchForexPriceUseCase(
      getIt<ForexRepository>(),
    ),
  );

  // Cubit
  getIt.registerFactory<ForexCubit>(
    () => ForexCubit(
      watchForexPrice: getIt<WatchForexPriceUseCase>(),
      dataSource: getIt<ForexWebSocketDataSource>(),
    ),
  );
}