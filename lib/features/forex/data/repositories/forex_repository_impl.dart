

import '../../domain/entities/forex_price.dart';
import '../../domain/repositories/forex_repository.dart';
import '../datasources/forex_websocket_datasource.dart';

class ForexRepositoryImpl implements ForexRepository {
  final ForexWebSocketDataSource dataSource;
  ForexRepositoryImpl({required this.dataSource});
  @override
  Stream<ForexPrice> watchPrice() {
   return dataSource.priceStream;
  }
}