
import 'dart:convert';
import '../../domain/entities/forex_price.dart';

class ForexPriceModel extends ForexPrice {
  const ForexPriceModel({
    required super.pair,
    required super.price,
  });

  factory ForexPriceModel.fromJson(Map<String, dynamic> json) {
    return ForexPriceModel(
      pair: json['pair'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }

  factory ForexPriceModel.fromRawString(String rawData) {
    final json = jsonDecode(rawData) as Map<String, dynamic>;
    return ForexPriceModel.fromJson(json);
  }
}