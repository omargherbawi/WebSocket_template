import '../entities/trade_entity.dart';
import '../repository/treade_repo.dart';

class WatchTradesUseCase {
  final TradeRepository repository;

  WatchTradesUseCase(this.repository);

  Stream<TradeEntity> call() {
    return repository.watchTrades().distinct();
  }
}