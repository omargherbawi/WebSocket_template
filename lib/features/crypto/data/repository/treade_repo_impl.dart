import '../../domain/entities/trade_entity.dart';
import '../datasource/trade_remote_data_source.dart';
import '../../domain/repository/treade_repo.dart';

class TradeRepositoryImpl implements TradeRepository {
  final TradeRemoteDataSource dataSource;

  TradeRepositoryImpl({required this.dataSource});

  @override
  Stream<TradeEntity> watchTrades() {
    return dataSource.stream;
  }
}