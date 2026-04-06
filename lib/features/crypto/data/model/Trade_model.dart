
import 'dart:convert';

import '../../domain/entities/trade_entity.dart';

class TradeModel extends TradeEntity {
  TradeModel({
    required super.price,
    required super.quantity,
    required super.isBuyerMaker,
  });

  factory TradeModel.fromJson(Map<String, dynamic> json) {
    return TradeModel(
      price: json['p'],
      quantity: json['q'],
      isBuyerMaker: json['m'],
    );
  }
   factory TradeModel.fromRaw(String raw) {
    return TradeModel.fromJson(jsonDecode(raw));
  }
}