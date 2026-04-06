

import '../../domain/entities/trade_entity.dart';
 


 
abstract class TradeState {}

class TradeInitial extends TradeState {}

class TradeLoading extends TradeState {}

class TradeLoaded extends TradeState {
  final TradeEntity trade;

  TradeLoaded(this.trade);
}

class TradeError extends TradeState {
  final String message;

  TradeError(this.message);
}