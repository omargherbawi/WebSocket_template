class TradeEntity {
  final String price;
  final String quantity;
  final bool isBuyerMaker;

  TradeEntity({
    required this.price,
    required this.quantity,
    required this.isBuyerMaker,
  });
}