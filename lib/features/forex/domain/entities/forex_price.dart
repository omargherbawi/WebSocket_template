
class ForexPrice {
  final String pair;
  final double price;

  const ForexPrice({
    required this.pair,
    required this.price,
  });

  @override
  bool operator ==(Object other) =>
      other is ForexPrice &&
      other.pair == pair &&
      other.price == price;

  @override
  int get hashCode => Object.hash(pair, price);
}