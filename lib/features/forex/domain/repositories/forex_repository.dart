
import '../entities/forex_price.dart';

abstract class ForexRepository {
  Stream<ForexPrice> watchPrice();
}