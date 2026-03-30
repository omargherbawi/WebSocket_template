

import '../entities/forex_price.dart';
import '../repositories/forex_repository.dart';

class WatchForexPriceUseCase {
  final ForexRepository repository;

  WatchForexPriceUseCase(this.repository);

  Stream<ForexPrice> call() {
    return repository
        .watchPrice()
        .distinct();
  }
}