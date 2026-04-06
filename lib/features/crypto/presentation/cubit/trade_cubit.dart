import 'dart:async';

import '../../../../global_imports.dart';
import '../../data/datasource/trade_remote_data_source.dart';
import '../../domain/usecases/watch_trades_use_case.dart';
import 'trade_state.dart';

class TradeCubit extends Cubit<TradeState> {
  final WatchTradesUseCase watchTrades;
  final TradeRemoteDataSource dataSource;

    StreamSubscription? subscription;


  TradeCubit(this.watchTrades, this.dataSource) : super(TradeInitial());

  void startWatching() {
    dataSource.connect();
    subscription = watchTrades.call().listen(
      (trade) => emit(TradeLoaded(trade)),
      onError: (error) => emit(TradeError(error.toString())),
      onDone: () => stopWatching(),
    );
  }

  void stopWatching() {
    subscription?.cancel();
    dataSource.disconnect();
  }

  @override
  Future<void> close() {
    subscription?.cancel();
    dataSource.disconnect();
    return super.close();
  }
}