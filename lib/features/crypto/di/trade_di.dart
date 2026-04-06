

import 'package:get_it/get_it.dart';

import '../data/datasource/trade_remote_data_source.dart';
import '../data/repository/treade_repo_impl.dart';
import '../domain/repository/treade_repo.dart';
import '../domain/usecases/watch_trades_use_case.dart';
import '../presentation/cubit/trade_cubit.dart';



final getIt = GetIt.instance;

void registerTradeDependencies() {
  // DataSource
  getIt.registerLazySingleton<TradeRemoteDataSource>(
    () => TradeRemoteDataSource(
      url: 'wss://stream.binance.com:9443/ws/btcusdt@trade',
    ),
  );

  // Repository
  getIt.registerLazySingleton<TradeRepository>(
    () => TradeRepositoryImpl(
      dataSource: getIt<TradeRemoteDataSource>(),
    ),
  );

  // UseCase
  getIt.registerLazySingleton<WatchTradesUseCase>(
    () => WatchTradesUseCase(
      getIt<TradeRepository>(),
    ),
  );

  // Cubit
  getIt.registerFactory<TradeCubit>(
    () => TradeCubit(
      getIt<WatchTradesUseCase>(),
      getIt<TradeRemoteDataSource>(),
    ),
  );
}