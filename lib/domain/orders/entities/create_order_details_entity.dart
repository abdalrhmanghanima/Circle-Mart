class CreateOrderDetailsEntity {
  final int productId;
  final double qty;
  final double netCost;

  const CreateOrderDetailsEntity({
    required this.productId,
    required this.qty,
    required this.netCost,
  });
}