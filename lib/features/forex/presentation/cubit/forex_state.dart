
import '../../domain/entities/forex_price.dart';

abstract class ForexState {}

class ForexInitial extends ForexState {}

class ForexPriceUpdated extends ForexState {
  final ForexPrice price;
  ForexPriceUpdated(this.price);
}

class ForexError extends ForexState {
  final String message;
  ForexError(this.message);
}