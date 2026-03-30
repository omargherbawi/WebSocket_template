
import 'dart:async';
import 'package:bloc/bloc.dart';

import '../../domain/usecases/watch_forex_price_usecase.dart';
import '../../data/datasources/forex_websocket_datasource.dart';
import 'forex_state.dart';

class ForexCubit extends Cubit<ForexState> {
  final WatchForexPriceUseCase watchForexPrice;
  final ForexWebSocketDataSource dataSource;
  StreamSubscription? subscription;

  ForexCubit({
    required WatchForexPriceUseCase watchForexPrice,
    required ForexWebSocketDataSource dataSource,
  })  : watchForexPrice = watchForexPrice,
        dataSource = dataSource,
        super(ForexInitial());

  void startWatching() {
    dataSource.connect();

    subscription = watchForexPrice().listen(
      (price) => emit(ForexPriceUpdated(price)),
      onError: (_) => emit(ForexError('انقطع الاتصال')),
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